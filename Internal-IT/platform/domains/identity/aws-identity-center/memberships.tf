locals {

  group_memberships = {

    Tier0 = [
      "emp-001@ayka.example",
      "admin-emp-002@ayka.example"
    ]

    Tier1 = [
      "emp-001@ayka.example",
      "emp-002@ayka.example",
      "emp-003@ayka.example",
      "emp-004@ayka.example",
      "emp-013@ayka.example",
      "emp-014@ayka.example"
    ]

    Tier2 = [
      "emp-005@ayka.example",
      "emp-006@ayka.example",
      "emp-007@ayka.example",
      "emp-008@ayka.example",
      "emp-009@ayka.example",
      "emp-010@ayka.example",
      "emp-011@ayka.example",
      "emp-012@ayka.example",
      "emp-015@ayka.example",
      "emp-016@ayka.example",
      "emp-017@ayka.example",
      "emp-018@ayka.example",
      "emp-019@ayka.example",
      "emp-020@ayka.example",
      "emp-021@ayka.example",
      "emp-022@ayka.example",
      "emp-023@ayka.example",
      "emp-024@ayka.example"
    ]

  }
}

data "aws_identitystore_user" "users" {
  for_each = toset(flatten(values(local.group_memberships)))

  identity_store_id = data.aws_ssoadmin_instances.this.identity_store_ids[0]

  alternate_identifier {
    unique_attribute {
      attribute_path  = "UserName"
      attribute_value = each.value
    }
  }
}

resource "aws_identitystore_group_membership" "memberships" {
  for_each = {
    for item in flatten([
      for group, users in local.group_memberships : [
        for user in users : {
          key   = "${group}-${user}"
          group = group
          user  = user
        }
      ]
      ]) : item.key => {
      group = item.group
      user  = item.user
    }
  }

  identity_store_id = data.aws_ssoadmin_instances.this.identity_store_ids[0]

  group_id  = aws_identitystore_group.groups[each.value.group].group_id
  member_id = data.aws_identitystore_user.users[each.value.user].user_id
}
