{ lib, ... }:
{
  disko.devices = {
    disk = {
      boot = {
        device = "/dev/disk/by-id/ata-Samsung_SSD_750_EVO_500GB_S3CJNWAHC89879Y";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            esp = {
              name = "ESP";
              size = "512M";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
              };
            };
            root = {
              name = "root";
              size = "100%";
              content = {
                type = "filesystem";
                format = "ext4";
                mountpoint = "/";
                mountOptions = [ "defaults" ];
              };
            };
          };
        };
      };

      openstack1 = {
        device = "/dev/disk/by-id/ata-ST500DM002-1BD142_S2ATEX6J";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            lvm = {
              size = "100%";
              content = {
                type = "lvm_pv";
                vg = "openstack-pool";
              };
            };
          };
        };
      };

      openstack2 = {
        device = "/dev/disk/by-id/ata-HGST_HTS721010A9E630_JR1004BNH1J4RM";
        type = "disk";
        content = {
          type = "gpt";
          partitions = {
            lvm = {
              size = "100%";
              content = {
                type = "lvm_pv";
                vg = "openstack-pool";
              };
            };
          };
        };
      };
    };

    lvm_vg = {
      openstack-pool = {
        type = "lvm_vg";
        lvs = {
          openstack = {
            size = "100%FREE";
            content = {
              type = "filesystem";
              format = "ext4";
              mountpoint = "/openstack-pool";
              mountOptions = [ "defaults" ];
            };
          };
        };
      };
    };
  };
}
