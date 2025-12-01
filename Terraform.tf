resource "aws_autoscaling_group" "absher_resilience" {
  # Deploy servers across two different physical zones for safety
  vpc_zone_identifier = ["subnet-riyadh-zone-a", "subnet-riyadh-zone-b"]
  
  # Always ensure at least 2 servers are running
  min_size = 2
  max_size = 10
}

