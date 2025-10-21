####################################
### Web EBS Volume Attach Policy ###
####################################

data "aws_iam_policy_document" "web_ebs_attach_policy_document" {
  statement {
    effect = "Allow"
    actions = [
      "ec2:AttachVolume",
      "ec2:DetachVolume",
      "ec2:DescribeVolumes"
    ]
    resources = [
      "arn:aws:ec2:*:*:instance/*",
      "arn:aws:ec2:*:*:volume/*"
    ]
    condition {
      test     = "StringEquals"
      variable = "aws:ResourceTag/Name"
      values = [
        "${var.envname}_${var.envtype}_web_instance",
        "${var.envname}_${var.envtype}_web_ebs_volume"
      ]
    }
  }
}

resource "aws_iam_policy" "web_ebs_attach_policy" {
  name   = "${var.envname}_${var.envtype}_Web_EBS_Attach_Policy"
  policy = data.aws_iam_policy_document.web_ebs_attach_policy_document.json
}

resource "aws_iam_policy_attachment" "web_ebs_attach_policy_attachment" {
  name       = "${var.envname}_${var.envtype}_Web_EBS_Attach_Policy-attachment"
  policy_arn = aws_iam_policy.web_ebs_attach_policy.arn
  roles      = [data.terraform_remote_state.foundation_infra.outputs.web_ec2_role_name]
}
