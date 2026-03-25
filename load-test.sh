#!/bin/bash

CPU_CORES=0
DURATION=600

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

LB_DNS=$(terraform output -raw website_url 2>/dev/null)

if [ -z "$LB_DNS" ]; then
    echo -e "${RED}Error: Could not get load balancer DNS${NC}"
    echo "Make sure you've run 'terraform apply' first!"
    exit 1
fi

echo -e "${GREEN}======================================${NC}"
echo -e "${GREEN}  Week 9: Auto Scaling Load Test${NC}"
echo -e "${GREEN}======================================${NC}"
echo ""
echo -e "${YELLOW}Test Configuration:${NC}"
echo "  CPU Cores: $CPU_CORES (0 = all)"
echo "  Duration: $DURATION seconds ($((DURATION/60)) minutes)"
echo "  Website: $LB_DNS"
echo ""
echo -e "${YELLOW}What happens:${NC}"
echo "  1. Generate high CPU load"
echo "  2. Trigger high CPU alarm (~10 min)"
echo "  3. Auto Scaling adds 2 instances"
echo "  4. Load distributed, CPU drops"
echo ""
echo -e "${RED}Press Ctrl+C to stop early${NC}"
echo ""

read -p "Press Enter to start..."
echo ""

echo -e "${GREEN}Starting CPU load test...${NC}"
echo "Running for $((DURATION/60)) minutes"
echo ""

stress --cpu $CPU_CORES --timeout ${DURATION}s --verbose

echo ""
echo -e "${GREEN}======================================${NC}"
echo -e "${GREEN}  Load test completed!${NC}"
echo -e "${GREEN}======================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  • CPU drops → scale-down after ~10 min"
echo "  • Check EC2 Console for instance count"
echo "  • View CloudWatch metrics and alarms"
echo ""