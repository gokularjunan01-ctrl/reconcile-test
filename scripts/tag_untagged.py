#!/usr/bin/env python3
import boto3, csv, argparse
parser = argparse.ArgumentParser()
parser.add_argument('--regions', default='ap-south-1')
parser.add_argument('--dry-run', action='store_true')
args = parser.parse_args()
regions = args.regions.split(',')
rows = []
for region in regions:
    sess = boto3.Session(region_name=region)
    ec2 = sess.resource('ec2')
    for inst in ec2.instances.all():
        tags = {t['Key']:t['Value'] for t in (inst.tags or [])}
        if 'pci_scope' not in tags:
            rows.append([region,'ec2',inst.id,'','missing pci_scope'])
            if not args.dry_run:
                inst.create_tags(Tags=[{'Key':'pci_scope','Value':'true'}])
with open('untagged_report.csv','w',newline='') as f:
    csv.writer(f).writerow(['region','resource_type','resource_id','arn','note'])
    csv.writer(f).writerows(rows)
print('wrote untagged_report.csv')