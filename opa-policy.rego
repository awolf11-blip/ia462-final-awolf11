package security.github_actions

import rego.v1

deny contains "workflow must define explicit permissions" if {
    not is_object(object.get(input, "permissions", null))
}

deny contains "workflow must not use permissions: write-all" if {
    input.permissions == "write-all"
}

deny contains msg if {
    some job_name
    job := input.jobs[job_name]
    object.get(job, "permissions", null) == "write-all"
    msg := sprintf("job %q must not use permissions: write-all", [job_name])
}

deny contains msg if {
    some job_name
    job := input.jobs[job_name]
    some step in object.get(job, "steps", [])
    action := object.get(step, "uses", "")
    action != ""
    not startswith(action, "./")
    not regex.match("^.+@[0-9a-f]{40}$", action)
    msg := sprintf("job %q uses an action that is not pinned to a full SHA: %s", [job_name, action])
}

test_accepts_sha_pinned_action if {
    violations := deny with input as {
        "permissions": {"contents": "read"},
        "jobs": {
            "build": {
                "steps": [
                    {"uses": "actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1"},
                ],
            },
        },
    }
    count(violations) == 0
}

test_rejects_tag_pinned_action if {
    violations := deny with input as {
        "permissions": {"contents": "read"},
        "jobs": {
            "build": {
                "steps": [{"uses": "actions/checkout@v4"}],
            },
        },
    }
    count(violations) == 1
}
