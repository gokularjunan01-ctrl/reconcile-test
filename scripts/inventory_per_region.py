#!/usr/bin/env python3
import csv, boto3, sys, argparse
parser = argparse.ArgumentParser()
parser.add_argument('--regions', default='ap-south-1,us-east-1')
args = parser.parse_args()
regions = args.regions.split(',')
w = csv.writer(sys.stdout)
w.writerow(['region','resource_type','resource_id','arn','note'])
for region in regions:
    sess = boto3.Session(region_name=region)
    ec2 = sess.client('ec2')
    for v in ec2.describe_vpcs().get('Vpcs', []):
        w.writerow([region,'vpc',v.get('VpcId'),'',v.get('CidrBlock')])
    try:
        for inst in ec2.describe_instances().get('Reservations', []):
            for i in inst.get('Instances', []):
                w.writerow([region,'ec2',i.get('InstanceId'),'',i.get('State',{}).get('Name')])
    except Exception:
        pass
    rds = sess.client('rds')
    try:
        for db in rds.describe_db_instances().get('DBInstances', []):
            w.writerow([region,'rds',db['DBInstanceIdentifier'],db['DBInstanceArn'],db.get('DBInstanceStatus')])
    except Exception:
        pass
