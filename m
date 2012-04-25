Message-ID: <4F978FF1.1060609@canonical.com>
Date: Wed, 25 Apr 2012 01:47:29 -0400
From: Ayan George <ayan.george@canonical.com>
MIME-Version: 1.0
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <4F7ACD74.8000206@free-h.org>
	<20120406094945.3458772d@stein>	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>	<4F847673.6050709@free-h.org>
	<20120410220811.083f5e34@stein>	<20120410222509.441742aa@stein>
	<4F8D8AFC.2060904@free-h.org>	<20120417221519.3c80385d@stein>
	<4F8DD20E.1060005@canonical.com>	<20120417235524.2ab17063@stein>
	<4F8E8B7E.7010900@free-h.org>	<4F917B77.9000107@canonical.com>
	<20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com> <4F93E3CF.4050409@ladisch.de>
In-Reply-To: <4F93E3CF.4050409@ladisch.de>
Content-Type: multipart/mixed; boundary="------------000600020905080103060105"
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ming Lei <ming.lei@canonical.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Anael <anael@free-h.org>, linux1394-devel@lists.sf.net

This is a multi-part message in MIME format.
--------------000600020905080103060105
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 04/22/2012 06:56 AM, Clemens Ladisch wrote:
> 
> It would be possible to make this a quirk for O2-Micro controllers,
> but with the patch below, it should work with the bus time not
> being off more than 64 seconds.  If we do not want to pretend that
> our bus time is real time, we could also drop the get_seconds()
> entirely.
> 
> Please try it out.
> 

Hi Clemens,

I tried your patch and I got the same results I normally do:  The
firewire drive I connect works if I load the module while the cable is
connected.  Otherwise, it fails.  I've attached logs of the failure
and success as well as the exact patch I applied.

-ayan



--------------000600020905080103060105
Content-Type: text/x-patch;
 name="ohci.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="ohci.patch"

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 0a0225a..b52a946 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2207,7 +2207,7 @@ static int ohci_enable(struct fw_card *card,
 {
 	struct fw_ohci *ohci = fw_ohci(card);
 	struct pci_dev *dev = to_pci_dev(card->device);
-	u32 lps, seconds, version, irqs;
+	u32 lps, version, irqs;
 	int i, ret;
 
 	if (software_reset(ohci)) {
@@ -2263,9 +2263,9 @@ static int ohci_enable(struct fw_card *card,
 		  (OHCI1394_MAX_PHYS_RESP_RETRIES << 8) |
 		  (200 << 16));
 
-	seconds = lower_32_bits(get_seconds());
-	reg_write(ohci, OHCI1394_IsochronousCycleTimer, seconds << 25);
-	ohci->bus_time = seconds & ~0x3f;
+	ohci->bus_time =
+		(lower_32_bits(get_seconds()) & ~0x7f) |
+		((reg_read(ohci, OHCI1394_IsochronousCycleTimer) >> 25) & 0x40);
 
 	version = reg_read(ohci, OHCI1394_Version) & 0x00ff00ff;
 	if (version >= OHCI_VERSION_1_1) {

--------------000600020905080103060105
Content-Type: text/plain; charset=UTF-8;
 name="did-not-work.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="did-not-work.txt"

WyAgNTQwLjIwMDY0M10gZmlyZXdpcmVfb2hjaSAwMDAwOjBjOjAwLjA6IFBDSSBJTlQgQSBk
aXNhYmxlZApbICA1NDAuMjAwNjUwXSBmaXJld2lyZV9vaGNpOiBSZW1vdmVkIGZ3LW9oY2kg
ZGV2aWNlLgpbICA1NTAuMTMzNDAyXSBmaXJld2lyZV9vaGNpIDAwMDA6MGM6MDAuMDogUENJ
IElOVCBBIC0+IEdTSSAxOSAobGV2ZWwsIGxvdykgLT4gSVJRIDE5ClsgIDU1MC4xMzM0MjNd
IGZpcmV3aXJlX29oY2kgMDAwMDowYzowMC4wOiBzZXR0aW5nIGxhdGVuY3kgdGltZXIgdG8g
NjQKWyAgNTUwLjE5NTQzNF0gZmlyZXdpcmVfb2hjaTogUmVnaXN0ZXIgYWNjZXNzIGZhaWx1
cmUgLSBwbGVhc2Ugbm90aWZ5IGxpbnV4MTM5NC1kZXZlbEBsaXN0cy5zZi5uZXQKWyAgNTUw
LjE5NTQ1OV0gZmlyZXdpcmVfb2hjaTogQWRkZWQgZnctb2hjaSBkZXZpY2UgMDAwMDowYzow
MC4wLCBPSENJIHYxLjEwLCA4IElSICsgOCBJVCBjb250ZXh0cywgcXVpcmtzIDB4MTAKWyAg
NTUwLjcwMjk3Nl0gZmlyZXdpcmVfY29yZTogY3JlYXRlZCBkZXZpY2UgZncwOiBHVUlEIDAy
OTMyYjAxMzg0ZmMwMDAsIFM0MDAKWyAgNjAxLjkwMzY0NF0gZmlyZXdpcmVfY29yZTogcGh5
IGNvbmZpZzogY2FyZCAwLCBuZXcgcm9vdD1mZmMxLCBnYXBfY291bnQ9NQpbICA2MDUuNTQz
MjI0XSBmaXJld2lyZV9jb3JlOiBwaHkgY29uZmlnOiBjYXJkIDAsIG5ldyByb290PWZmYzEs
IGdhcF9jb3VudD01ClsgIDYwNS42MzM3MDNdIGZpcmV3aXJlX2NvcmU6IHBoeSBjb25maWc6
IGNhcmQgMCwgbmV3IHJvb3Q9ZmZjMSwgZ2FwX2NvdW50PTUKWyAgNjA4LjQ2OTU2M10gZmly
ZXdpcmVfY29yZTogY3JlYXRlZCBkZXZpY2UgZncxOiBHVUlEIDAwOTBhOTIzNmU2OWU2NTcs
IFM0MDAsIDIgY29uZmlnIFJPTSByZXRyaWVzClsgIDYwOC40ODk0NDhdIHNjc2k2IDogU0JQ
LTIgSUVFRS0xMzk0ClsgIDYwOC40ODk2MDhdIHNjc2k3IDogU0JQLTIgSUVFRS0xMzk0Clsg
IDYzOC42NDkxMjVdIGZpcmV3aXJlX3NicDI6IGZ3MS4wOiBvcmIgcmVwbHkgdGltZWQgb3V0
LCByY29kZT0weDExClsgIDYzOC42NDkxNDFdIGZpcmV3aXJlX3NicDI6IGZ3MS4xOiBvcmIg
cmVwbHkgdGltZWQgb3V0LCByY29kZT0weDExClsgIDY2OC44MTAxNjZdIGZpcmV3aXJlX3Ni
cDI6IGZ3MS4wOiBvcmIgcmVwbHkgdGltZWQgb3V0LCByY29kZT0weDExClsgIDY2OC44MTAx
ODNdIGZpcmV3aXJlX3NicDI6IGZ3MS4xOiBvcmIgcmVwbHkgdGltZWQgb3V0LCByY29kZT0w
eDExClsgIDY5OC45NzExOTBdIGZpcmV3aXJlX3NicDI6IGZ3MS4wOiBvcmIgcmVwbHkgdGlt
ZWQgb3V0LCByY29kZT0weDExClsgIDY5OC45NzEyMDddIGZpcmV3aXJlX3NicDI6IGZ3MS4x
OiBvcmIgcmVwbHkgdGltZWQgb3V0LCByY29kZT0weDExClsgIDcyOS4xMzIyMDVdIGZpcmV3
aXJlX3NicDI6IGZ3MS4wOiBvcmIgcmVwbHkgdGltZWQgb3V0LCByY29kZT0weDExClsgIDcy
OS4xMzIyMjNdIGZpcmV3aXJlX3NicDI6IGZ3MS4xOiBvcmIgcmVwbHkgdGltZWQgb3V0LCBy
Y29kZT0weDExClsgIDc1OS4yOTMyNzhdIGZpcmV3aXJlX3NicDI6IGZ3MS4wOiBvcmIgcmVw
bHkgdGltZWQgb3V0LCByY29kZT0weDExClsgIDc1OS4yOTMyOTZdIGZpcmV3aXJlX3NicDI6
IGZ3MS4xOiBvcmIgcmVwbHkgdGltZWQgb3V0LCByY29kZT0weDExClsgIDc4OS40NTQzMDVd
IGZpcmV3aXJlX3NicDI6IGZ3MS4wOiBvcmIgcmVwbHkgdGltZWQgb3V0LCByY29kZT0weDEx
ClsgIDc4OS40NTQzMTRdIGZpcmV3aXJlX3NicDI6IGZ3MS4wOiBmYWlsZWQgdG8gbG9naW4g
dG8gTFVOIDAwMDAKWyAgNzg5LjQ1NDMyNF0gZmlyZXdpcmVfc2JwMjogZncxLjE6IG9yYiBy
ZXBseSB0aW1lZCBvdXQsIHJjb2RlPTB4MTEKWyAgNzg5LjQ1NDMyOF0gZmlyZXdpcmVfc2Jw
MjogZncxLjE6IGZhaWxlZCB0byBsb2dpbiB0byBMVU4gMDAwMQo=
--------------000600020905080103060105
Content-Type: text/plain; charset=UTF-8;
 name="did-work.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="did-work.txt"

WyAxNzM3LjQ1MzgwOV0gZmlyZXdpcmVfc2JwMjogcmVsZWFzZWQgZncxLjAsIHRhcmdldCA2
OjA6MApbIDE3MzcuNDU0MTU1XSBmaXJld2lyZV9zYnAyOiByZWxlYXNlZCBmdzEuMSwgdGFy
Z2V0IDc6MDowClsgMTc0MS40NjA3MzFdIGZpcmV3aXJlX29oY2kgMDAwMDowYzowMC4wOiBQ
Q0kgSU5UIEEgZGlzYWJsZWQKWyAxNzQxLjQ2MDczN10gZmlyZXdpcmVfb2hjaTogUmVtb3Zl
ZCBmdy1vaGNpIGRldmljZS4KWyAxNzUyLjQ0NzQyNl0gZmlyZXdpcmVfb2hjaSAwMDAwOjBj
OjAwLjA6IFBDSSBJTlQgQSAtPiBHU0kgMTkgKGxldmVsLCBsb3cpIC0+IElSUSAxOQpbIDE3
NTIuNDQ3NDQ1XSBmaXJld2lyZV9vaGNpIDAwMDA6MGM6MDAuMDogc2V0dGluZyBsYXRlbmN5
IHRpbWVyIHRvIDY0ClsgMTc1Mi41MDIyMzBdIGZpcmV3aXJlX29oY2k6IEFkZGVkIGZ3LW9o
Y2kgZGV2aWNlIDAwMDA6MGM6MDAuMCwgT0hDSSB2MS4xMCwgOCBJUiArIDggSVQgY29udGV4
dHMsIHF1aXJrcyAweDEwClsgMTc1My4wMDE3ODRdIGZpcmV3aXJlX2NvcmU6IGNyZWF0ZWQg
ZGV2aWNlIGZ3MDogR1VJRCAwMjkzMmIwMTM4NGZjMDAwLCBTNDAwClsgMTc1My4wMDE4MDFd
IGZpcmV3aXJlX2NvcmU6IHBoeSBjb25maWc6IGNhcmQgMSwgbmV3IHJvb3Q9ZmZjMSwgZ2Fw
X2NvdW50PTUKWyAxNzUzLjM1NTA5OF0gZmlyZXdpcmVfY29yZTogcGh5IGNvbmZpZzogY2Fy
ZCAxLCBuZXcgcm9vdD1mZmMxLCBnYXBfY291bnQ9NQpbIDE3NTYuMDc2MzA5XSBzY3NpOCA6
IFNCUC0yIElFRUUtMTM5NApbIDE3NTYuMDc2NTc1XSBzY3NpOSA6IFNCUC0yIElFRUUtMTM5
NApbIDE3NTYuMDc2NjcyXSBmaXJld2lyZV9jb3JlOiBjcmVhdGVkIGRldmljZSBmdzE6IEdV
SUQgMDA5MGE5MjM2ZTY5ZTY1NywgUzQwMCwgMSBjb25maWcgUk9NIHJldHJpZXMKWyAxNzU2
LjcxMDk5M10gZmlyZXdpcmVfc2JwMjogZncxLjA6IGxvZ2dlZCBpbiB0byBMVU4gMDAwMCAo
MCByZXRyaWVzKQpbIDE3NTYuNzI4Mjc5XSBzY3NpIDg6MDowOjA6IERpcmVjdC1BY2Nlc3Mg
ICAgIFdEICAgICAgIE15IEJvb2sgICAgICAgICAgMTAyOCBQUTogMCBBTlNJOiA0ClsgMTc1
Ni43Mjg2MjZdIHNkIDg6MDowOjA6IEF0dGFjaGVkIHNjc2kgZ2VuZXJpYyBzZzIgdHlwZSAw
ClsgMTc1Ni43MzQ4MjFdIHNkIDg6MDowOjA6IFtzZGJdIDI5MzAyNzcxNjggNTEyLWJ5dGUg
bG9naWNhbCBibG9ja3M6ICgxLjUwIFRCLzEuMzYgVGlCKQpbIDE3NTYuNzM4OTAwXSBzZCA4
OjA6MDowOiBbc2RiXSBXcml0ZSBQcm90ZWN0IGlzIG9mZgpbIDE3NTYuNzM4OTA4XSBzZCA4
OjA6MDowOiBbc2RiXSBNb2RlIFNlbnNlOiAxMCAwMCAwMCAwMApbIDE3NTYuNzQyMjIzXSBz
ZCA4OjA6MDowOiBbc2RiXSBDYWNoZSBkYXRhIHVuYXZhaWxhYmxlClsgMTc1Ni43NDIyMzFd
IHNkIDg6MDowOjA6IFtzZGJdIEFzc3VtaW5nIGRyaXZlIGNhY2hlOiB3cml0ZSB0aHJvdWdo
ClsgMTc1Ni43NTY2NzddIHNkIDg6MDowOjA6IFtzZGJdIENhY2hlIGRhdGEgdW5hdmFpbGFi
bGUKWyAxNzU2Ljc1NjY4Nl0gc2QgODowOjA6MDogW3NkYl0gQXNzdW1pbmcgZHJpdmUgY2Fj
aGU6IHdyaXRlIHRocm91Z2gKWyAxNzU2Ljc3NzYzN10gIHNkYjogc2RiMQpbIDE3NTYuODEy
MjA3XSBzZCA4OjA6MDowOiBbc2RiXSBDYWNoZSBkYXRhIHVuYXZhaWxhYmxlClsgMTc1Ni44
MTIyMjNdIHNkIDg6MDowOjA6IFtzZGJdIEFzc3VtaW5nIGRyaXZlIGNhY2hlOiB3cml0ZSB0
aHJvdWdoClsgMTc1Ni44MTIyMzddIHNkIDg6MDowOjA6IFtzZGJdIEF0dGFjaGVkIFNDU0kg
ZGlzawo=
--------------000600020905080103060105--

