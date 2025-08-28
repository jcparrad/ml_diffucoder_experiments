
# Expanding Boot Volume and Resizing Partitions in Oracle OCI

This guide provides a step-by-step process to fully utilize the 300GB boot volume assigned to your Oracle OCI instance. We will expand the partition, resize the logical volume, and adjust the filesystem to take advantage of the entire space.

---

## 📝 **Step 1:** Resize the Partition (`sda3`)
First, we need to extend the `sda3` partition to use the remaining unallocated space.

```bash
sudo yum update -y

# Use growpart to safely extend the partition
sudo growpart /dev/sda 3

# Verify the partition layout
lsblk
```
You should now see `sda3` extended to a larger size.

---

## 📝 **Step 2:** Resize the LVM Volume
Next, we need to expand the Logical Volume to reflect the new space.

```bash
# Resize the Physical Volume (PV)
sudo pvresize /dev/sda3

# Extend the Logical Volume to use all free space
sudo lvextend -l +100%FREE /dev/mapper/ocivolume-root
```

---

## 📝 **Step 3:** Resize the Filesystem
Finally, grow the filesystem to recognize the new space:

### If you are using `xfs`:
```bash
sudo xfs_growfs /
```

### If you are using `ext4`:
```bash
sudo resize2fs /dev/mapper/ocivolume-root
```

---

## 📝 **Step 4:** Verify the Changes
Run the following to see the updated space:
```bash
df -h
```

You should see around **300GB** available under `/`.

---

## 🚀 **Step 5 (Optional): Reboot**
To ensure all changes are applied correctly, you may reboot your instance:
```bash
sudo reboot
```

---

## 🎯 **Next Steps**
Now you have sufficient space to install CUDA or any other dependencies without running out of disk space.

Would you like to continue with the CUDA installation process? 
