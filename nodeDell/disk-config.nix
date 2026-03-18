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
            zfs = {
              size = "100%";
              content = {
                type = "zfs";
                pool = "openstack-pool";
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
            zfs = {
              size = "100%";
              content = {
                type = "zfs";
                pool = "openstack-pool";
              };
            };
          };
        };
      };
    };

    zpool = {
      openstack-pool = {
        type = "zpool";
        # Two disks of different sizes (500GB + 1TB); using mirror sacrifices
        # half the larger disk but provides redundancy. Change to "" for a stripe.
        mode = "mirror";
        options = {
          ashift = "12";
        };
        rootFsOptions = {
          compression = "lz4";
          "com.sun:auto-snapshot" = "false";
        };
        mountpoint = "/openstack-pool";
      };
    };
  };
}
