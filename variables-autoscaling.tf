##
# (c) 2021-2026
#     Cloud Ops Works LLC - https://cloudops.works/
#     Find us on:
#       GitHub: https://github.com/cloudopsworks
#       WebSite: https://cloudops.works
#     Distributed Under Apache v2.0 License
#

##
# name: "" # (Optional) The name of the EC2 Auto Scaling Group. Default: "".
variable "name" {
  description = "The name of the EC2 Auto Scaling Group"
  type        = string
  default     = ""
}

##
# name_prefix: "" # (Optional) The name prefix of the EC2 Auto Scaling Group. Default: "".
variable "name_prefix" {
  description = "The name prefix of the EC2 Auto Scaling Group"
  type        = string
  default     = ""
}

##
# asg:  # (Optional) Auto Scaling Group and Launch Template configuration. Created when asg.create = true (default).
#   create: true  # (Optional) Whether to create ASG resources. Default: true.
#   type: "t3.micro"  # (Optional) Instance type for the Launch Template. Required if not using asg.instance_requirements and asg.mixed_instances = false.
#   ami:  # (Required) AMI selection. One of ami.id or ami.name must be provided to resolve an AMI.
#     id: "ami-0123456789abcdef0"  # (Optional) AMI ID. If set, takes precedence over ami.name.
#     name: "my-ami-*"  # (Optional) AMI name/pattern to search for when ami.id is not provided.
#     architecture: "x86_64"  # (Optional) Restrict search by architecture. Default: "x86_64". Allowed values: "x86_64", "arm64".
#     most_recent: true  # (Optional) Select most recent AMI when using name/filters. Default: true.
#     owners: ["self"]  # (Optional) AMI owners to search. Default: ["self"]. Allowed values: "self", "amazon", "aws-marketplace", or specific AWS account IDs.
#     filters:  # (Optional) Additional filters for AMI lookup.
#       - name: "tag:Build"  # (Optional) Filter name as supported by EC2 describe-images API (e.g., name, tag:*, architecture, etc.).
#         values: ["2025-*"]  # (Optional) Values for the above filter.
#     auto_update:  # (Optional) Enable automated AMI roll-out via EventBridge + SSM Automation.
#       enabled: false  # (Optional) When true, creates EventBridge rule and SSM doc to update the Launch Template to the latest AMI matching filters on backup completion events. Default: false.
#       dead_letter_sqs: ""  # (Optional) SQS queue ARN for EventBridge dead-letter delivery of failed AMI update events. When set, the module also grants the rule permission to send to the queue. Default: "".
#   user_data: |  # (Optional) Plain-text user data. Will be base64-encoded automatically if non-empty. Default: "".
#     #!/bin/bash
#     echo "hello"
#   user_data_base64: ""  # (Optional) Base64-encoded user data. Used only when user_data is empty. Default: "".
#   user_data_file: ""  # (Optional) Path to a local file whose contents are base64-encoded as user data. Used only when both user_data and user_data_base64 are empty. Default: "".
#   user_data_compressed: false  # (Optional) Gzip-compress the user data before base64 encoding (base64gzip instead of base64encode). Applies to user_data and user_data_file only; user_data_base64 is passed through untouched. Useful to stay within the 16 KB EC2 user data limit. Default: false.
#   monitoring: false  # (Optional) Detailed monitoring for instances (Launch Template). Default: false.
#   license_specification: "arn:aws:license-manager:us-east-1:123456789012:license-configuration:lic-0123456789abcdef"  # (Optional) License Manager license configuration ARN attached to the Launch Template. Omit or set to "" to skip. Default: "".
#   auto_recovery: true  # (Optional) Instance maintenance auto recovery. true maps to "default", false maps to "disabled"; omit to leave unmanaged. Default: null.
#   cloudwatch_agent:  # (Optional) CloudWatch Agent installation, configuration, and workload-detection targeting.
#     enabled: false  # (Optional) Enable CloudWatch Agent integration. Default: false.
#     install: true  # (Optional) Add the install step (runs AWS-ConfigureAWSPackage for AmazonCloudWatchAgent) to the module's CloudWatch Agent SSM document. Runs before the configure step; a failed install stops the run. Default: true.
#     configure: true  # (Optional) Add the configure step (runs AmazonCloudWatch-ManageAgent to configure and start the agent) to the module's CloudWatch Agent SSM document. Runs after the install step when both are enabled. Default: true.
#     create_config_parameter: true  # (Optional) Create the SSM Parameter Store value that stores the agent JSON configuration. A change to the stored configuration re-runs the agent association on every target. Default: true.
#     config_parameter_name: "AmazonCloudWatch-my-asg-config"  # (Optional) SSM parameter name for the agent configuration. Default: "AmazonCloudWatch-${local.name}-config".
#     append_default_configuration: true  # (Optional) Shallow-merge configuration with the default memory/disk metric collection profile. Default: true.
#     namespace: "CWAgent"  # (Optional) CloudWatch namespace used by the default configuration. Default: "CWAgent".
#     metrics_collection_interval: 60  # (Optional) Metrics collection interval in seconds for the default configuration. Default: 60.
#     run_as_user: "root"  # (Optional) Operating system user used by the CloudWatch Agent default configuration. Default: "root".
#     configuration: {}  # (Optional) Custom CloudWatch Agent JSON configuration as a YAML object. Default: {}.
#     package_name: "AmazonCloudWatchAgent"  # (Optional) Package name passed to AWS-ConfigureAWSPackage. Default: "AmazonCloudWatchAgent".
#     package_version: "latest"  # (Optional) Package version passed to AWS-ConfigureAWSPackage. Default: "latest".
#     installation_type: "Uninstall and reinstall"  # (Optional) Installation type for package updates. Default: "Uninstall and reinstall". Valid option for updates: "Uninstall and reinstall".
#     mode: "ec2"  # (Optional) AmazonCloudWatch-ManageAgent mode. Default: "ec2". Valid options include: "ec2", "onPremise", "auto".
#     restart: "yes"  # (Optional) Restart/start the agent after configuration. Default: "yes". Valid options: "yes", "no".
#     attach_managed_policies: true  # (Optional) Attach CloudWatchAgentServerPolicy when iam.create=true; AmazonSSMManagedInstanceCore is provided by iam.ssm_enabled by default and skipped here to avoid duplicate attachments. Default: true.
#     target:  # (Optional) SSM association target override. Defaults to the CloudWatch Agent tag for ASG lifecycle targeting. The association always also requires tag:aws:autoscaling:groupName = this ASG name, so it never reaches instances outside this ASG.
#       key: "tag:CloudWatchAgent"  # (Optional) SSM target key. Use "tag:<TagKey>" or "InstanceIds". Default: "tag:<workload_detection.tag_key>".
#       values: ["enabled"]  # (Optional) SSM target values. Required when key is "InstanceIds"; otherwise defaults to [workload_detection.tag_value].
#     schedule_expression: null  # (Optional) State Manager schedule expression, for example "rate(1 day)". Default: null.
#     max_concurrency: "10%"  # (Optional) Maximum concurrent association executions. Default: AWS default.
#     max_errors: "1"  # (Optional) Maximum failed association executions. Default: AWS default.
#     wait_for_success_timeout_seconds: null  # (Optional) Seconds Terraform waits for association success. Default: provider default.
#     traces:  # (Optional) Trace receivers added to the agent configuration. All are opt-in; only the keys you set are written, so the agent's own defaults apply. Any receiver enabled here also adds the CloudWatchAgentTracesPolicy inline policy (X-Ray write and sampling) when iam.create=true.
#       application_signals:  # (Optional) CloudWatch Application Signals. Requires CloudWatch Agent 1.300040.0+ and Application Signals enabled once per account and Region.
#         enabled: false  # (Optional) Receive ADOT/OpenTelemetry traces and metrics on OTLP 127.0.0.1:4316 (HTTP) and 4315 (gRPC); spans go to X-Ray and metrics go as EMF to the /aws/application-signals/data log group. The agent also serves the X-Ray sampling proxy on TCP 0.0.0.0:2000. Default: false.
#         rules: []  # (Optional) Cardinality rules passed to logs.metrics_collected.application_signals.rules. Each item: rule_name, selectors [{dimension, match}], action ("keep", "drop", "replace"), replacements [{target_dimension, value}] (required for "replace"). Default: [].
#         limiter: {}  # (Optional) Metric limiter passed to logs.metrics_collected.application_signals.limiter: disabled (bool), drop_threshold (number, agent default 500), rotation_interval (e.g. "1h"), log_dropped_metrics (bool). Default: {} (agent defaults).
#       otlp:  # (Optional) Generic OpenTelemetry trace receiver; forwards spans to AWS X-Ray.
#         enabled: false  # (Optional) Receive OTLP traces from the OpenTelemetry SDK. Default: false.
#         grpc_endpoint: "127.0.0.1:4317"  # (Optional) OTLP gRPC listen address in ip:port format. Default: agent default "127.0.0.1:4317".
#         http_endpoint: "127.0.0.1:4318"  # (Optional) OTLP HTTP listen address in ip:port format. Default: agent default "127.0.0.1:4318".
#       xray:  # (Optional) X-Ray SDK/daemon-compatible receiver; forwards segments to AWS X-Ray.
#         enabled: false  # (Optional) Receive X-Ray SDK segments over UDP and serve remote sampling over TCP. Default: false.
#         bind_address: "127.0.0.1:2000"  # (Optional) UDP listen address for segments in ip:port format. Default: agent default "127.0.0.1:2000".
#         tcp_proxy:  # (Optional) TCP proxy for X-Ray remote sampling.
#           bind_address: "127.0.0.1:2000"  # (Optional) TCP listen address in ip:port format. Default: agent default "127.0.0.1:2000". Must use a port other than 2000 when application_signals is also enabled.
#       transit_spans_in_otlp_format: false  # (Optional) Send spans to X-Ray in OTLP format, which keeps span events in Transaction Search. Default: agent default (false).
#     workload_detection:  # (Optional) Instance tag used by CloudWatch console tag-based workload detection/deployment.
#       enabled: false  # (Optional) Add the workload-detection target tag even when cloudwatch_agent.enabled is false. Default: false.
#       tag_key: "CloudWatchAgent"  # (Optional) EC2 instance tag key used for SSM targeting and CloudWatch console tag-based deployment. Default: "CloudWatchAgent".
#       tag_value: "enabled"  # (Optional) EC2 instance tag value used for SSM targeting and CloudWatch console tag-based deployment. Default: "enabled".
#   ebs:  # (Optional) EBS and block device settings for the Launch Template.
#     ebs_optimized: true  # (Optional) Enable EBS optimization. Default: AWS/AMI default.
#     block_device:  # (Optional) List of block device mappings.
#       - device_name: "/dev/xvda"  # (Required) Device name as recognized by the OS.
#         volume_size: 8  # (Required) EBS volume size in GiB.
#         volume_type: "gp3"  # (Optional) Default: "gp3". Allowed values: "gp3", "gp2", "io1", "io2", "sc1", "st1", "standard".
#         iops: 3000  # (Optional) IOPS (required for io1/io2, ignored for gp2/gp3 unless specified).
#         throughput: 125  # (Optional) MiB/s throughput (gp3 only).
#         encrypted: false  # (Optional) Encrypt the volume. Default: false.
#         kms_key_id: ""  # (Optional) KMS key ID/ARN when encrypted = true.
#         delete_on_termination: true  # (Optional) Delete volume on instance termination. Default: true.
#         no_device: false  # (Optional) Suppress the specified device mapping. Default: false.
#         virtual_name: ""  # (Optional) For ephemeral devices (rarely used). Default: "".
#   spot:  # (Optional) All Spot configuration. Works in two modes depending on asg.mixed_instances.enabled.
#     enabled: false  # (Optional) Enable Spot. Default: false. With mixed_instances.enabled = false this sets Launch Template market options (single instance type). With mixed_instances.enabled = true it drives the ASG mixed instances policy across every override, and no market options are placed on the Launch Template (AWS rejects that combination).
#     interruption_behavior: "terminate"  # (Optional) Action on interruption; Launch Template mode only. Default: "terminate". Allowed values: "hibernate", "stop", "terminate".
#     instance_type: "one-time"  # (Optional) Spot request type; Launch Template mode only. Default: null. Allowed values: "one-time", "persistent".
#     max_price: "0.05"  # (Optional) Maximum hourly price; Launch Template mode only. Default: null (On-Demand price).
#     capacity_rebalance: false  # (Optional) Proactively replace Spot instances that receive a rebalance recommendation, instead of waiting for the two-minute interruption notice. Default: null (unset). Note: AWS may temporarily exceed asg.max_size by up to 10% of desired capacity while rebalancing, and graceful shutdown depends on lifecycle hooks this module does not yet manage.
#     distribution:  # (Optional) Mixed instances policy distribution; used only when mixed_instances.enabled = true. When spot.enabled = true and this is omitted, defaults to 100% Spot with the price-capacity-optimized strategy.
#       on_demand:  # (Optional) On-Demand portion of the fleet.
#         allocation_strategy: "prioritized"  # (Optional) Default: null. Allowed values: "lowest-price", "prioritized".
#         base_capacity: 0  # (Optional) Absolute number of On-Demand instances launched before any Spot capacity. Default: 0 when spot.enabled = true.
#         percentage_above_base: 0  # (Optional) Percentage of capacity above base_capacity fulfilled On-Demand, from 0 through 100. Default: 0 when spot.enabled = true (all Spot).
#       spot:  # (Optional) Spot portion of the fleet.
#         allocation_strategy: "price-capacity-optimized"  # (Optional) Default: "price-capacity-optimized" when spot.enabled = true. Allowed values: "lowest-price", "capacity-optimized", "capacity-optimized-prioritized", "price-capacity-optimized". AWS discourages "lowest-price": replacement instances land in pools just as likely to be interrupted.
#         instance_pools: 2  # (Optional) Number of Spot pools to diversify across. Only valid with the "lowest-price" strategy. Default: null.
#         max_price: "0.05"  # (Optional) Maximum hourly price. Default: null (On-Demand price).
#   instance_requirements:  # (Optional) Flexible instance selection instead of a fixed asg.type (Launch Template).
#     instance_types: ["t3a.micro"]  # (Optional) Allowed instance type names (e.g., t3a.micro).
#     memory_mib:  # (Optional) Memory requirement in MiB.
#       min: 0  # (Optional) Minimum memory in MiB. Default: 0.
#       max: 4096  # (Optional) Maximum memory in MiB. Default: null.
#     vcpu_count:  # (Optional) vCPU requirement.
#       min: 0  # (Optional) Minimum vCPUs. Default: 0.
#       max: 2  # (Optional) Maximum vCPUs. Default: null.
#   metadata_options:  # (Optional) Instance Metadata Service (IMDS) options (Launch Template).
#     http_endpoint: "enabled"  # (Optional) Control IMDS endpoint availability. Default: "enabled". Allowed values: "enabled", "disabled".
#     http_put_response_hop_limit: null  # (Optional) Allowed network hops for PUT (1-64). Default: null.
#     http_tokens: "required"  # (Optional) Require IMDSv2 session tokens. Default: "required"; "optional" is rejected.
#     instance_metadata_tags: "disabled"  # (Optional) Include instance tags in IMDS. Default: "disabled". Allowed values: "enabled", "disabled".
#     http_protocol_ipv6: "disabled"  # (Optional) Enable the IPv6 IMDS endpoint. Default: "disabled". Allowed values: "enabled", "disabled".
#   key_pair:  # (Optional) Module-managed EC2 key pair.
#     create: false  # (Optional) Create and attach a key pair. Default: false.
#     name: ""  # (Optional) Key pair name when create = true. Default: "key/${local.name}".
#   secrets_manager_enabled: true  # (Optional) When key_pair.create = true, save keys to Secrets Manager. Default: true.
#   vpc:  # (Required) Networking configuration for the ASG.
#     subnet_ids: ["subnet-12345"]  # (Required) Subnet IDs where instances will be launched.
#     security_group_ids: ["sg-12345"]  # (Optional) Additional SGs to attach.
#     availability_zones: ["us-east-1a"]  # (Optional) Explicit AZs for the ASG. Default: provider computes from subnets.
#   security_group:  # (Optional) Module-managed Security Group and its rules.
#     create: false  # (Optional) Create a security group. Default: false.
#     rules:  # (Optional) Map of ingress/egress rules (key = rule id).
#       ssh-ingress:  # (Optional) Example rule key.
#         description: "Allow SSH"  # (Optional) Description. Default: "Rule for ${local.name} access".
#         type: "ingress"  # (Optional) Rule direction. Default: "ingress". Allowed values: "ingress", "egress".
#         protocol: "tcp"  # (Optional) Protocol. Default: "-1". Allowed values: "tcp", "udp", "icmp", "-1", etc.
#         from_port: 22  # (Optional) From port (or ICMP type). Default: 0.
#         to_port: 22  # (Optional) To port (or ICMP code). Default: 0.
#         cidr_blocks: ["0.0.0.0/0"]  # (Optional) IPv4 CIDR ranges.
#         ipv6_cidr_blocks: []  # (Optional) IPv6 CIDR ranges.
#         self: false  # (Optional) If true, the SG itself is a source/destination.
#         source_security_group: ""  # (Optional) Source SG name to look up; when set it takes precedence over source_security_group_id. Default: "".
#         source_security_group_id: ""  # (Optional) Source SG ID for ingress. Used when source_security_group is unset.
#   min_size: 1  # (Optional) Minimum number of instances in the ASG. Default: 1.
#   max_size: 2  # (Optional) Maximum number of instances in the ASG. Default: 1.
#   desired_capacity: 1  # (Optional) Desired capacity. Default: 1.
#   desired: 1  # (Optional) Alias for desired_capacity. Default: 1.
#   enabled_metrics: ["GroupMinSize"]  # (Optional) List of ASG metrics to collect. Default: [].
#   termination_policies: ["Default"]  # (Optional) Termination policies. Default: ["Default"]. Allowed values: "OldestInstance", "OldestLaunchTemplate", "ClosestToNextInstanceHour", "Default".
#   suspended_processes: ["HealthCheck"]  # (Optional) Processes to suspend. Default: []. Allowed values: "HealthCheck", "AZRebalance", "ReplaceUnhealthy", "AlarmNotification", "ScheduledActions", "AddToLoadBalancer".
#   health_check:  # (Optional) Health check configuration for the ASG.
#     type: "ELB"  # (Optional) Health check type. Default: "ELB". Allowed values: "EC2", "ELB".
#     grace_period: 300  # (Optional) Seconds to ignore unhealthy checks after launch. Default: 300.
#   force_delete: false  # (Optional) Force delete the ASG and all instances. Default: false.
#   availability_zone_distribution: "balanced"  # (Optional) Capacity distribution strategy across AZs. Default: null. Allowed values: "balanced", "prioritized".
#   mixed_instances:  # (Optional) Mixed Instances Policy. Also accepts a plain boolean for backwards compatibility, in which case overrides are read from the deprecated asg.instance_types.
#     enabled: false  # (Optional) Use a Mixed Instances Policy. Default: false. Combine with spot.enabled = true for multi-size Spot.
#     overrides:  # (Required when enabled) List of instance overrides. Each entry sets exactly one of type or instance_requirements.
#       - type: "m6i.large"  # (Optional) Explicit instance type for this override. Mutually exclusive with instance_requirements.
#         capacity: "2"  # (Optional) Weighted capacity in units. Default: null (AWS weights every type equally). Must be set on all overrides or none. Keep the spread between weights narrow, and see asg.desired_capacity_type for automatic vCPU/memory weighting.
#         launch_template_id: "lt-0123456789abcdef0"  # (Optional) Override Launch Template, for example to pair an arm64 type with a matching AMI. Default: the module-managed Launch Template.
#         launch_template_version: "$Latest"  # (Optional) Version of the override Launch Template. Default: "$Latest".
#       - instance_requirements:  # (Optional) Attribute-based instance selection. Mutually exclusive with type. Lets AWS pick every matching instance type, which widens Spot pool diversity and lowers interruption risk.
#           vcpu_count:  # (Required) vCPU range.
#             min: 4  # (Required) Minimum vCPUs.
#             max: 16  # (Optional) Maximum vCPUs. Default: null.
#           memory_mib:  # (Required) Memory range in MiB.
#             min: 8192  # (Required) Minimum memory in MiB.
#             max: 65536  # (Optional) Maximum memory in MiB. Default: null.
#           allowed_instance_types: ["m6i.*", "m6a.*"]  # (Optional) Restrict selection to these type patterns. Default: null.
#           excluded_instance_types: ["t*"]  # (Optional) Exclude these type patterns. Default: null.
#           burstable_performance: "excluded"  # (Optional) Default: null. Allowed values: "included", "excluded", "required".
#           cpu_manufacturers: ["intel", "amd"]  # (Optional) Default: null. Allowed values: "intel", "amd", "amazon-web-services".
#           instance_generations: ["current"]  # (Optional) Default: null. Allowed values: "current", "previous".
#           max_spot_price_percentage: 100  # (Optional) Cap Spot price as a percentage of the optimal On-Demand price. Default: null.
#   instance_types:  # (Deprecated) Legacy override list, superseded by mixed_instances.overrides. Still honoured when mixed_instances.overrides is unset.
#     - type: "t3.micro"  # (Required) Instance type for this override.
#       capacity: "1"  # (Optional) Weighted capacity as string. Default: null.
#   desired_capacity_type: "units"  # (Optional) Unit that desired_capacity, min_size, and max_size are expressed in. Default: null ("units"). Allowed values: "units", "vcpu", "memory-mib". AWS recommends pairing "vcpu" or "memory-mib" with instance_requirements overrides so weights are derived automatically instead of hand-maintained.
#   instance_refresh:  # (Optional) Rolling instance refresh strategy.
#     enabled: false  # (Optional) Enable instance refresh. Default: false.
#     strategy: "Rolling"  # (Optional) Refresh strategy. Default: "Rolling". Allowed values: "Rolling".
#     min_healthy_percentage: 90  # (Optional) Minimum healthy percentage during refresh. Default: 90.
#     max_healthy_percentage: 100  # (Optional) Maximum healthy percentage during refresh. Default: null.
#     instance_warmup: 300  # (Optional) Warm-up time in seconds. Default: null.
#     triggers: ["launch_template"]  # (Optional) Events that trigger refresh. Default: [].
#   extra_tags:  # (Optional) Extra tags applied to instances. Launch Template tag specifications propagate these tags to instances, attached EBS volumes, network interfaces, and Spot instance requests when asg.spot.enabled = true.
#     Owner: "you@example.com"
#   backup:  # (Optional) Backup tagging for AWS Backup plan discovery.
#     enabled: false  # (Optional) Add backup discovery tags. Default: false.
#     only_tag: true  # (Optional) Apply only tags (no backup resources). Default: true.
#     schedule: "daily"  # (Optional) Tag to indicate backup schedule. Default: "daily". Allowed values: "hourly", "daily", "weekly", "monthly".
#   scaling_policies:  # (Optional) List of Auto Scaling policies to attach to the ASG.
#     - name: "cpu-target"  # (Required) Unique policy name key.
#       adjustment_type: "ChangeInCapacity"  # (Optional) For simple/step scaling. Default: "ChangeInCapacity". Allowed values: "ChangeInCapacity", "ExactCapacity", "PercentChangeInCapacity".
#       scaling_adjustment: 1  # (Optional) Change amount for simple/step scaling.
#       cooldown: 300  # (Optional) Cooldown in seconds. Default: 300.
#       tracking_configuration:  # (Optional) Target tracking configuration.
#         target_value: 50.0  # (Required) Target value for the metric.
#         predefined:  # (Optional) Use a predefined ASG metric.
#           metric_type: "ASGAverageCPUUtilization"  # (Required) Metric type. Allowed values: "ASGAverageCPUUtilization", "ASGAverageNetworkIn", "ASGAverageNetworkOut", "ALBRequestCountPerTarget".
#           resource_label: "app/my-alb/50dc6c495c0c"  # (Optional) Required only for ALB metrics.
#         customized:  # (Optional) Use CloudWatch metric math/metrics.
#           metrics:  # (Optional) List of metric data queries.
#             - label: "MyMetric"  # (Optional) Label for the time series.
#               id: "m1"  # (Required) Unique within the policy.
#               expression: "m2 / m3"  # (Optional) Metric math expression.
#               return_data: true  # (Optional) Whether to return this time series. Default: true.
#               metric_stat:  # (Optional) Required when not using expression.
#                 metric:
#                   namespace: "AWS/EC2"  # (Required) Metric namespace.
#                   metric_name: "CPUUtilization"  # (Required) Metric name.
#                   dimensions:  # (Optional) Metric dimensions.
#                     - name: "AutoScalingGroupName"  # (Required) Dimension name.
#                       value: "my-asg"  # (Required) Dimension value.
#                 stat: "Average"  # (Required) Statistic.
#                 period: 60  # (Required) Period in seconds.
#                 unit: "Percent"  # (Optional) Unit for the metric.
#       predictive_scaling:  # (Optional) Predictive scaling configuration.
#         target_value: 50.0  # (Required) Target capacity utilization.
#         metric_pair:  # (Optional) Predefined pair metric for load vs. capacity.
#           metric_type: "ALBRequestCountPerTarget"  # (Required) Predefined pair type.
#           resource_label: "app/my-alb/50dc6c495c0c"  # (Required for ALB metrics) Resource label.
#         customized_load:  # (Optional) Customized load metric.
#           id: "load1"  # (Required) Unique identifier.
#           label: "Load"  # (Optional) Label for the metric.
#           expression: ""  # (Optional) Math expression.
#           return_data: true  # (Optional) Default: true.
#           metric_stat:  # (Optional) Metric statistics.
#             metric:
#               namespace: "AWS/EC2"
#               metric_name: "CPUUtilization"
#               dimensions:
#                 - name: "AutoScalingGroupName"
#                   value: "my-asg"
#             stat: "Average"
#             unit: "Percent"
#         customized_capacity:  # (Optional) Customized capacity metric.
#           id: "cap1"  # (Required) Unique identifier.
#           label: "Capacity"  # (Optional) Label for the metric.
#           expression: ""  # (Optional) Math expression.
#           return_data: true  # (Optional) Default: true.
#           metric_stat:
#             metric:
#               namespace: "AWS/EC2"
#               metric_name: "CPUUtilization"
#               dimensions:
#                 - name: "AutoScalingGroupName"
#                   value: "my-asg"
#             stat: "Average"
#             unit: "Percent"
#         customized_scaling:  # (Optional) Customized scaling metric.
#           data_queries:  # (Optional) List of metric data queries.
#             - id: "scale1"  # (Required) Unique identifier.
#               label: "Scaling"  # (Optional) Label for the metric.
#               expression: ""  # (Optional) Math expression.
#               return_data: true  # (Optional) Default: true.
#               metric_stat:
#                 metric:
#                   namespace: "AWS/EC2"
#                   metric_name: "CPUUtilization"
#                   dimensions:
#                     - name: "AutoScalingGroupName"
#                       value: "my-asg"
#                 stat: "Average"
#                 unit: "Percent"
variable "asg" {
  description = "The Auto Scaling Group and Launch Template configuration"
  type        = any
  default     = {}

  validation {
    condition = (
      coalesce(try(var.asg.metadata_options.http_endpoint, null), "enabled") == "enabled"
      || coalesce(try(var.asg.metadata_options.http_endpoint, null), "enabled") == "disabled"
    )
    error_message = "asg.metadata_options.http_endpoint must be either \"enabled\" or \"disabled\" when provided."
  }

  validation {
    condition     = coalesce(try(var.asg.metadata_options.http_tokens, null), "required") == "required"
    error_message = "asg.metadata_options.http_tokens is enforced as \"required\" for IMDSv2; omit it or set it to \"required\"."
  }

  validation {
    condition = (
      try(var.asg.metadata_options.http_put_response_hop_limit == null, true)
      || try(
        var.asg.metadata_options.http_put_response_hop_limit >= 1
        && var.asg.metadata_options.http_put_response_hop_limit <= 64,
        false
      )
    )
    error_message = "asg.metadata_options.http_put_response_hop_limit must be null or a value from 1 through 64."
  }

  validation {
    condition = (
      coalesce(try(var.asg.metadata_options.instance_metadata_tags, null), "disabled") == "enabled"
      || coalesce(try(var.asg.metadata_options.instance_metadata_tags, null), "disabled") == "disabled"
    )
    error_message = "asg.metadata_options.instance_metadata_tags must be either \"enabled\" or \"disabled\" when provided."
  }

  validation {
    condition = (
      try(var.asg.cloudwatch_agent.target.key, null) == null
      || try(var.asg.cloudwatch_agent.target.key == "InstanceIds", false)
      || try(startswith(var.asg.cloudwatch_agent.target.key, "tag:"), false)
    )
    error_message = "asg.cloudwatch_agent.target.key must be \"InstanceIds\" or \"tag:<TagKey>\" when provided."
  }

  validation {
    condition = (
      try(var.asg.cloudwatch_agent.target.key, null) != "InstanceIds"
      || length(coalesce(try(var.asg.cloudwatch_agent.target.values, null), [])) > 0
    )
    error_message = "asg.cloudwatch_agent.target.values must include at least one instance ID when asg.cloudwatch_agent.target.key is \"InstanceIds\"."
  }

  validation {
    condition = (
      try(var.asg.cloudwatch_agent.restart, null) == null
      || try(contains(["yes", "no"], var.asg.cloudwatch_agent.restart), false)
    )
    error_message = "asg.cloudwatch_agent.restart must be \"yes\" or \"no\" when provided."
  }

  # The Application Signals pipeline always binds the X-Ray sampling proxy to TCP 0.0.0.0:2000,
  # and the xray receiver's TCP proxy defaults to 127.0.0.1:2000; the agent would fail to start.
  validation {
    condition = !(
      try(tobool(var.asg.cloudwatch_agent.traces.application_signals.enabled), false)
      && try(tobool(var.asg.cloudwatch_agent.traces.xray.enabled), false)
      && endswith(coalesce(try(tostring(var.asg.cloudwatch_agent.traces.xray.tcp_proxy.bind_address), null), "127.0.0.1:2000"), ":2000")
    )
    error_message = "asg.cloudwatch_agent.traces.xray.tcp_proxy.bind_address must use a port other than 2000 when traces.application_signals is also enabled: Application Signals already serves the X-Ray sampling proxy on TCP 0.0.0.0:2000."
  }

  validation {
    condition = (
      length(try(var.asg.instance_requirements, {})) == 0
      || try(var.asg.type, "") == ""
    )
    error_message = "asg.type conflicts with asg.instance_requirements; EC2 rejects a launch template that carries both. Set one or the other."
  }

  validation {
    condition = (
      !try(tobool(var.asg.mixed_instances), try(var.asg.mixed_instances.enabled, false))
      || length(try(var.asg.mixed_instances.overrides, var.asg.instance_types, [])) > 0
    )
    error_message = "asg.mixed_instances.overrides must list at least one override when mixed instances are enabled."
  }

  validation {
    condition = alltrue([
      for o in try(var.asg.mixed_instances.overrides, var.asg.instance_types, []) :
      (try(o.type, null) != null) != (length(try(o.instance_requirements, {})) > 0)
    ])
    error_message = "Each asg.mixed_instances.overrides entry must set exactly one of type or instance_requirements."
  }

  # AWS: "When you add weights to an existing group, include weights for all instance types
  # currently in use." A partially weighted override list silently mis-sizes the group.
  validation {
    condition = (
      length([for o in try(var.asg.mixed_instances.overrides, var.asg.instance_types, []) : o if try(o.capacity, null) != null]) == 0
      || length([for o in try(var.asg.mixed_instances.overrides, var.asg.instance_types, []) : o if try(o.capacity, null) != null])
      == length(try(var.asg.mixed_instances.overrides, var.asg.instance_types, []))
    )
    error_message = "asg.mixed_instances.overrides weights must be set on every override or on none of them."
  }

  # AWS: "Set your weights and desired capacity so that the desired capacity is at least two
  # to three times larger than your largest weight."
  validation {
    condition = (
      length([for o in try(var.asg.mixed_instances.overrides, var.asg.instance_types, []) : o if try(o.capacity, null) != null]) == 0
      || try(var.asg.desired_capacity, var.asg.desired, 1) >= 2 * max([
        for o in try(var.asg.mixed_instances.overrides, var.asg.instance_types, []) : tonumber(try(o.capacity, 1))
      ]...)
    )
    error_message = "asg.desired_capacity must be at least twice the largest override weight; with weights, desired capacity is expressed in units, not instances."
  }

  validation {
    condition = (
      try(var.asg.spot.distribution.spot.allocation_strategy, null) == null
      || try(contains(
        ["lowest-price", "capacity-optimized", "capacity-optimized-prioritized", "price-capacity-optimized"],
        var.asg.spot.distribution.spot.allocation_strategy
      ), false)
    )
    error_message = "asg.spot.distribution.spot.allocation_strategy must be one of \"lowest-price\", \"capacity-optimized\", \"capacity-optimized-prioritized\", or \"price-capacity-optimized\"."
  }

  validation {
    condition = (
      try(var.asg.spot.distribution.on_demand.allocation_strategy, null) == null
      || try(contains(["lowest-price", "prioritized"], var.asg.spot.distribution.on_demand.allocation_strategy), false)
    )
    error_message = "asg.spot.distribution.on_demand.allocation_strategy must be either \"lowest-price\" or \"prioritized\"."
  }

  # spot_instance_pools is only honoured by the lowest-price strategy.
  validation {
    condition = (
      try(var.asg.spot.distribution.spot.instance_pools, null) == null
      || try(var.asg.spot.distribution.spot.allocation_strategy, null) == "lowest-price"
    )
    error_message = "asg.spot.distribution.spot.instance_pools is only valid when asg.spot.distribution.spot.allocation_strategy is \"lowest-price\"."
  }

  validation {
    condition = (
      try(var.asg.spot.distribution.on_demand.percentage_above_base, null) == null
      || try(
        var.asg.spot.distribution.on_demand.percentage_above_base >= 0
        && var.asg.spot.distribution.on_demand.percentage_above_base <= 100,
        false
      )
    )
    error_message = "asg.spot.distribution.on_demand.percentage_above_base must be a value from 0 through 100."
  }

  validation {
    condition = (
      try(var.asg.desired_capacity_type, null) == null
      || try(contains(["units", "vcpu", "memory-mib"], var.asg.desired_capacity_type), false)
    )
    error_message = "asg.desired_capacity_type must be one of \"units\", \"vcpu\", or \"memory-mib\"."
  }
}

##
# timeouts:  # (Optional) Operation timeouts for the Auto Scaling Group resource.
#   update: "20m"  # (Optional) Timeout for create/update operations. Default: "20m".
#   delete: "20m"  # (Optional) Timeout for delete operations. Default: "20m".
variable "timeouts" {
  description = "The operation timeouts of the Auto Scaling Group"
  type        = any
  default     = {}
}

##
# iam:  # (Optional) IAM resources configuration for EC2 instances (role and instance profile).
#   create: true  # (Optional) Create IAM role and instance profile and attach to instances. Default: true.
#   path: "/service-role/"  # (Optional) Path for the IAM role and instance profile. Default: null.
#   role_description: "Role for ${name}"  # (Optional) Description for the IAM role. Default: "IAM Instance Role ${local.name}".
#   permissions_boundary: "arn:aws:iam::...:policy/..."  # (Optional) ARN of the permissions boundary policy. Default: null.
#   logs_enabled: false  # (Optional) Enable CloudWatch Logs delivery policy. Default: false.
#   ssm_enabled: true  # (Optional) Attach AmazonSSMManagedInstanceCore to the created IAM role. Set false only when an equivalent policy is supplied separately. Default: true.
#   role_policies:  # (Optional) Map or list of additional managed policy ARN attachments; AmazonSSMManagedInstanceCore is attached by iam.ssm_enabled by default. Default: {}.
#     CloudWatchAgentServerPolicy: "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
#   policies:  # (Optional) Inline IAM policies created and attached to the role. Default: [].
#     - name: "extra-access"  # (Required) Name of the inline policy.
#       statements:  # (Required) List of policy statements.
#         - sid: "AllowS3Read"  # (Optional) Statement identifier.
#           effect: "Allow"  # (Optional) Statement effect. Default: "Allow". Allowed values: "Allow", "Deny".
#           actions: ["s3:GetObject"]  # (Required) List of IAM actions.
#           resources: ["arn:aws:s3:::my-bucket/*"]  # (Required) List of resource ARNs.
#           principals:  # (Optional) List of principals for the statement.
#             - type: "AWS"  # (Required) Principal type, for example "AWS" or "Service".
#               identifiers: ["arn:aws:iam::123456789012:root"]  # (Required) Principal identifiers.
#           conditions:  # (Optional) List of statement conditions.
#             - test: "StringEquals"  # (Required) Condition operator.
#               variable: "s3:prefix"  # (Required) Condition key.
#               values: ["home/"]  # (Required) Condition values.
#   extra_tags:  # (Optional) Extra tags to apply to IAM resources. Default: {}.
#     Team: "Platform"
variable "iam" {
  description = "The IAM role and instance profile configuration for ASG instances"
  type        = any
  default     = {}
}
