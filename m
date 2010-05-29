MIME-Version: 1.0
Date: Fri, 28 May 2010 23:48:23 -0400
Message-ID: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>
Subject: Kino and dvgrab not working with camcorder, firewire appears to be 
	broken
From: "H. S." <hs.samix@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,


I am trying to use Kino or dvgrab on a Debian Testing machine running
kernel 2.6.32-trunk-686 to grab video from a MiniDV camcorder Sony DCR
TRV25. It used to work in an older kernel quite a while ago but hasn't
worked for me since the newer firewire stack came into the kernel.

I see that firewire is now handled differently in the kernel and that
/dev/fw? devices are formed instead of /dev/raw1394. Since Kino demands
the latter, I have created a symbolic link /dev/raw1394 to /dev/fw0 (or
fw1, as the case may be).

I have these modules loaded:
$> lsmod | grep fire
firewire_sbp2           9575  0
firewire_net            9181  0
firewire_ohci          16477  0
firewire_core          30915  3 firewire_sbp2,firewire_net,firewire_ohci
crc_itu_t               1035  1 firewire_core
scsi_mod              101073  3 firewire_sbp2,sr_mod,libata


When I connect the MiniDV camera to the firewire port, I get these error
messages in syslog (trimmed some irrelevant info for better formatting):
46:09 krnl [ 2422.285885] firewire_core: created device fw1: GUID
08004601024aca36, S100
46:09 krnl [ 2422.285897] firewire_core: phy config: card 0, new
root=ffc1, gap_count=5
46:10 krnl [ 2423.440290] firewire_ohci: isochronous cycle inconsistent
46:10 krnl [ 2423.940722] firewire_core: phy config: card 0, new
root=ffc1, gap_count=5
46:11 krnl [ 2425.088778] firewire_ohci: isochronous cycle inconsistent
46:12 krnl [ 2425.589206] firewire_core: phy config: card 0, new
root=ffc1, gap_count=5
46:13 krnl [ 2426.737153] firewire_ohci: isochronous cycle inconsistent
46:14 krnl [ 2427.878295] firewire_ohci: isochronous cycle inconsistent
46:15 krnl [ 2429.019461] firewire_ohci: isochronous cycle inconsistent
46:17 krnl [ 2430.160755] firewire_ohci: isochronous cycle inconsistent
46:18 krnl [ 2431.301908] firewire_ohci: isochronous cycle inconsistent
46:19 krnl [ 2432.443191] firewire_ohci: isochronous cycle inconsistent


dvgrab gives the following error:
--------------------------------------------------------------
$> dvgrab  -i
Found AV/C device with GUID 0x08004601024aca36
Going interactive. Press '?' for help.
send oopsPaused" 00:09:09:17 ""          sec

send oops

send oops
send oops
send oops
send oops--:-- ""          sec
send oops
send oops
send oops
send oops
send oops--:-- ""          sec
.
.
and so on
.
.
--------------------------------------------------------------

The devices in /dev are owned by root:video and I belong to video group:
$> ls -l /dev/fw[01]
crw-rw---- 1 root video 252, 0 May 28 15:31 /dev/fw0

This is the PCI card I am using which has a firewire port:
$> lspci | grep 1394
02:0b.0 FireWire (IEEE 1394): Agere Systems FW322/323 (rev 61)

I have verified that the firewire cable and the camcorder works
properly on another computer (Macbook pro).

Kino still doesn't work, I complains that raw1394 module is not
available. But those isochronous error message still trouble me.
Anybody now what is going on? How is one supposed to get around this
problem?

Thanks.



