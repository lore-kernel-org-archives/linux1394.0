Message-ID: <4E2DCF18.1030309@gatzka.org>
Date: Mon, 25 Jul 2011 22:16:24 +0200
From: Stephan Gatzka <stephan@gatzka.org>
MIME-Version: 1.0
Subject: [PATCH] Moved code from the bus reset tasklet into a workqueue.
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
	micalg=sha1; boundary="------------ms010508090701000606050905"
Reply-To: stephan@gatzka.org
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

This is a cryptographically signed message in MIME format.

--------------ms010508090701000606050905
Content-Type: text/plain; charset="ISO-8859-15"; format=flowed
Content-Transfer-Encoding: quoted-printable

Moved code from the bus reset tasklet into a workqueue. Code inside=20
bus_reset_work may now sleep. This is a prerequisite to support a phy=20
from Texas Instruments cleanly. The patch to support this phy will be=20
submitted later.

Signed-off-by: Stephan Gatzka <stephan@gatzka.org>
---
  drivers/firewire/ohci.c |   18 ++++++++++--------
  1 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index bcf792f..8d38ba4 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -42,6 +42,7 @@
  #include <linux/string.h>
  #include <linux/time.h>
  #include <linux/vmalloc.h>
+#include <linux/workqueue.h>

  #include <asm/byteorder.h>
  #include <asm/page.h>
@@ -226,7 +227,7 @@ struct fw_ohci {

  	__le32    *self_id_cpu;
  	dma_addr_t self_id_bus;
-	struct tasklet_struct bus_reset_tasklet;
+	struct work_struct bus_reset_work;

  	u32 self_id_buffer[512];
  };
@@ -856,7 +857,7 @@ static __le32 *handle_ar_packet(struct ar_context=20
*ctx, __le32 *buffer)
  	 *
  	 * Alas some chips sometimes emit bus reset packets with a
  	 * wrong generation.  We set the correct generation for these
-	 * at a slightly incorrect time (in bus_reset_tasklet).
+	 * at a slightly incorrect time (in bus_reset_work).
  	 */
  	if (evt =3D=3D OHCI1394_evt_bus_reset) {
  		if (!(ohci->quirks & QUIRK_RESET_PACKET))
@@ -1710,9 +1711,10 @@ static u32 update_bus_time(struct fw_ohci *ohci)
  	return ohci->bus_time | cycle_time_seconds;
  }

-static void bus_reset_tasklet(unsigned long data)
+static void bus_reset_work(struct work_struct *work)
  {
-	struct fw_ohci *ohci =3D (struct fw_ohci *)data;
+	struct fw_ohci *ohci =3D
+		container_of(work, struct fw_ohci, bus_reset_work);
  	int self_id_count, i, j, reg;
  	int generation, new_generation;
  	unsigned long flags;
@@ -1884,7 +1886,7 @@ static irqreturn_t irq_handler(int irq, void *data)
  	log_irqs(event);

  	if (event & OHCI1394_selfIDComplete)
-		tasklet_schedule(&ohci->bus_reset_tasklet);
+		queue_work(fw_workqueue, &ohci->bus_reset_work);

  	if (event & OHCI1394_RQPkt)
  		tasklet_schedule(&ohci->ar_request_ctx.tasklet);
@@ -2252,7 +2254,7 @@ static int ohci_set_config_rom(struct fw_card *card,
  	 * then set up the real values for the two registers.
  	 *
  	 * We use ohci->lock to avoid racing with the code that sets
-	 * ohci->next_config_rom to NULL (see bus_reset_tasklet).
+	 * ohci->next_config_rom to NULL (see bus_reset_work).
  	 */

  	next_config_rom =3D
@@ -3231,8 +3233,7 @@ static int __devinit pci_probe(struct pci_dev *dev,
  	spin_lock_init(&ohci->lock);
  	mutex_init(&ohci->phy_reg_mutex);

-	tasklet_init(&ohci->bus_reset_tasklet,
-		     bus_reset_tasklet, (unsigned long)ohci);
+	INIT_WORK(&ohci->bus_reset_work, bus_reset_work);

  	err =3D pci_request_region(dev, 0, ohci_driver_name);
  	if (err) {
@@ -3374,6 +3375,7 @@ static void pci_remove(struct pci_dev *dev)
  	ohci =3D pci_get_drvdata(dev);
  	reg_write(ohci, OHCI1394_IntMaskClear, ~0);
  	flush_writes(ohci);
+	cancel_work_sync(&ohci->bus_reset_work);
  	fw_core_remove_card(&ohci->card);

  	/*
-- 1.7.1


--------------ms010508090701000606050905
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIRmjCC
BVAwggQ4oAMCAQICEAPiF4+NdMBtRDxTa+/tAMswDQYJKoZIhvcNAQEFBQAwgd0xCzAJBgNV
BAYTAlVTMRcwFQYDVQQKEw5WZXJpU2lnbiwgSW5jLjEfMB0GA1UECxMWVmVyaVNpZ24gVHJ1
c3QgTmV0d29yazE7MDkGA1UECxMyVGVybXMgb2YgdXNlIGF0IGh0dHBzOi8vd3d3LnZlcmlz
aWduLmNvbS9ycGEgKGMpMDkxHjAcBgNVBAsTFVBlcnNvbmEgTm90IFZhbGlkYXRlZDE3MDUG
A1UEAxMuVmVyaVNpZ24gQ2xhc3MgMSBJbmRpdmlkdWFsIFN1YnNjcmliZXIgQ0EgLSBHMzAe
Fw0xMDExMTMwMDAwMDBaFw0xMTExMTMyMzU5NTlaMIIBEzEXMBUGA1UEChMOVmVyaVNpZ24s
IEluYy4xHzAdBgNVBAsTFlZlcmlTaWduIFRydXN0IE5ldHdvcmsxRjBEBgNVBAsTPXd3dy52
ZXJpc2lnbi5jb20vcmVwb3NpdG9yeS9SUEEgSW5jb3JwLiBieSBSZWYuLExJQUIuTFREKGMp
OTgxHjAcBgNVBAsTFVBlcnNvbmEgTm90IFZhbGlkYXRlZDEzMDEGA1UECxMqRGlnaXRhbCBJ
RCBDbGFzcyAxIC0gTmV0c2NhcGUgRnVsbCBTZXJ2aWNlMRcwFQYDVQQDFA5TdGVwaGFuIEdh
dHprYTEhMB8GCSqGSIb3DQEJARYSc3RlcGhhbkBnYXR6a2Eub3JnMIIBIjANBgkqhkiG9w0B
AQEFAAOCAQ8AMIIBCgKCAQEA6MONCKn0uaXw8CwS/CduKXcaBvuM8TIQJihZ454lq5AiTR+V
kYp1Az0UvH75OSlWDkhglUf7we2tlbjRBy2NkqX2Ox3HGV5aroILnj7gHIeVJkMLRM5V15YT
71ODKkKXtW5kvBSsKxHZcDPR4dlO/JOz9G98YUnSdO3T0SHLhd+o9MZRa1jT/z3XbE2J0BK7
JTtfnYbQb/OEVCYxgNQLhacR3G5Pydx5bUJFZUUdWlw2Vy0KqAmNtqRJ4W5mr0FfMNCAf50o
++DamOJEoQ5DeRt17fUurQnY9jYFgyMvtt7bV1g8L2F7o2pDK7AjEH3nDJ4E1yenKPpxOLsB
/k2zCwIDAQABo4HSMIHPMAkGA1UdEwQCMAAwRAYDVR0gBD0wOzA5BgtghkgBhvhFAQcXATAq
MCgGCCsGAQUFBwIBFhxodHRwczovL3d3dy52ZXJpc2lnbi5jb20vcnBhMAsGA1UdDwQEAwIF
oDAdBgNVHSUEFjAUBggrBgEFBQcDBAYIKwYBBQUHAwIwUAYDVR0fBEkwRzBFoEOgQYY/aHR0
cDovL2luZGMxZGlnaXRhbGlkLWczLWNybC52ZXJpc2lnbi5jb20vSW5kQzFEaWdpdGFsSUQt
RzMuY3JsMA0GCSqGSIb3DQEBBQUAA4IBAQAJdAfE+L7KNUpBcTZjWxvTExXw4IJ2k378QuuS
i1LV1aBnc3aGiREOV3Nh2mS/dRkG9GTgCZlZ/t9WCwlmqQUqI/z9vFtf1yXPxeTPF5jxrXz3
tYsoGA5SI/XLfbvi7CiFLp+JwmDwp0KcSD7yVjzELmtzcFJq0T+nKowoyjaYwjc184gXChPf
QGZOco1HtNfxer2ZFOrSvB5XOw6aCZZ1L86pYm1nTD9PTyMnYarxHS8TVQuVYK4dbeAZtGYz
S3r0a29tIG2kEJcBvD6+TJKTNjmSs6cav5Bt8gftF40hq2AEDJBdsi90rYJrIA4jTGy0Jz+w
VHuP0LnEqkbtFeJeMIIFUDCCBDigAwIBAgIQA+IXj410wG1EPFNr7+0AyzANBgkqhkiG9w0B
AQUFADCB3TELMAkGA1UEBhMCVVMxFzAVBgNVBAoTDlZlcmlTaWduLCBJbmMuMR8wHQYDVQQL
ExZWZXJpU2lnbiBUcnVzdCBOZXR3b3JrMTswOQYDVQQLEzJUZXJtcyBvZiB1c2UgYXQgaHR0
cHM6Ly93d3cudmVyaXNpZ24uY29tL3JwYSAoYykwOTEeMBwGA1UECxMVUGVyc29uYSBOb3Qg
VmFsaWRhdGVkMTcwNQYDVQQDEy5WZXJpU2lnbiBDbGFzcyAxIEluZGl2aWR1YWwgU3Vic2Ny
aWJlciBDQSAtIEczMB4XDTEwMTExMzAwMDAwMFoXDTExMTExMzIzNTk1OVowggETMRcwFQYD
VQQKEw5WZXJpU2lnbiwgSW5jLjEfMB0GA1UECxMWVmVyaVNpZ24gVHJ1c3QgTmV0d29yazFG
MEQGA1UECxM9d3d3LnZlcmlzaWduLmNvbS9yZXBvc2l0b3J5L1JQQSBJbmNvcnAuIGJ5IFJl
Zi4sTElBQi5MVEQoYyk5ODEeMBwGA1UECxMVUGVyc29uYSBOb3QgVmFsaWRhdGVkMTMwMQYD
VQQLEypEaWdpdGFsIElEIENsYXNzIDEgLSBOZXRzY2FwZSBGdWxsIFNlcnZpY2UxFzAVBgNV
BAMUDlN0ZXBoYW4gR2F0emthMSEwHwYJKoZIhvcNAQkBFhJzdGVwaGFuQGdhdHprYS5vcmcw
ggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDow40IqfS5pfDwLBL8J24pdxoG+4zx
MhAmKFnjniWrkCJNH5WRinUDPRS8fvk5KVYOSGCVR/vB7a2VuNEHLY2SpfY7HccZXlquggue
PuAch5UmQwtEzlXXlhPvU4MqQpe1bmS8FKwrEdlwM9Hh2U78k7P0b3xhSdJ07dPRIcuF36j0
xlFrWNP/PddsTYnQErslO1+dhtBv84RUJjGA1AuFpxHcbk/J3HltQkVlRR1aXDZXLQqoCY22
pEnhbmavQV8w0IB/nSj74NqY4kShDkN5G3Xt9S6tCdj2NgWDIy+23ttXWDwvYXujakMrsCMQ
fecMngTXJ6co+nE4uwH+TbMLAgMBAAGjgdIwgc8wCQYDVR0TBAIwADBEBgNVHSAEPTA7MDkG
C2CGSAGG+EUBBxcBMCowKAYIKwYBBQUHAgEWHGh0dHBzOi8vd3d3LnZlcmlzaWduLmNvbS9y
cGEwCwYDVR0PBAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMEBggrBgEFBQcDAjBQBgNVHR8E
STBHMEWgQ6BBhj9odHRwOi8vaW5kYzFkaWdpdGFsaWQtZzMtY3JsLnZlcmlzaWduLmNvbS9J
bmRDMURpZ2l0YWxJRC1HMy5jcmwwDQYJKoZIhvcNAQEFBQADggEBAAl0B8T4vso1SkFxNmNb
G9MTFfDggnaTfvxC65KLUtXVoGdzdoaJEQ5Xc2HaZL91GQb0ZOAJmVn+31YLCWapBSoj/P28
W1/XJc/F5M8XmPGtfPe1iygYDlIj9ct9u+LsKIUun4nCYPCnQpxIPvJWPMQua3NwUmrRP6cq
jCjKNpjCNzXziBcKE99AZk5yjUe01/F6vZkU6tK8Hlc7DpoJlnUvzqlibWdMP09PIydhqvEd
LxNVC5Vgrh1t4Bm0ZjNLevRrb20gbaQQlwG8Pr5MkpM2OZKzpxq/kG3yB+0XjSGrYAQMkF2y
L3StgmsgDiNMbLQnP7BUe4/QucSqRu0V4l4wggbuMIIF1qADAgECAhBxFWYFSuSRIU3pvET5
rNPcMA0GCSqGSIb3DQEBBQUAMIHKMQswCQYDVQQGEwJVUzEXMBUGA1UEChMOVmVyaVNpZ24s
IEluYy4xHzAdBgNVBAsTFlZlcmlTaWduIFRydXN0IE5ldHdvcmsxOjA4BgNVBAsTMShjKSAx
OTk5IFZlcmlTaWduLCBJbmMuIC0gRm9yIGF1dGhvcml6ZWQgdXNlIG9ubHkxRTBDBgNVBAMT
PFZlcmlTaWduIENsYXNzIDEgUHVibGljIFByaW1hcnkgQ2VydGlmaWNhdGlvbiBBdXRob3Jp
dHkgLSBHMzAeFw0wOTA1MDEwMDAwMDBaFw0xOTA0MzAyMzU5NTlaMIHdMQswCQYDVQQGEwJV
UzEXMBUGA1UEChMOVmVyaVNpZ24sIEluYy4xHzAdBgNVBAsTFlZlcmlTaWduIFRydXN0IE5l
dHdvcmsxOzA5BgNVBAsTMlRlcm1zIG9mIHVzZSBhdCBodHRwczovL3d3dy52ZXJpc2lnbi5j
b20vcnBhIChjKTA5MR4wHAYDVQQLExVQZXJzb25hIE5vdCBWYWxpZGF0ZWQxNzA1BgNVBAMT
LlZlcmlTaWduIENsYXNzIDEgSW5kaXZpZHVhbCBTdWJzY3JpYmVyIENBIC0gRzMwggEiMA0G
CSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDtxEffKigdfAZru9chMslsE4/psY1BTjT32gvj
avpliCALERPpm+BJTotv1QHQXw1HkYpaTHQ+P8aRCbtMNJ6NbqGCUWL3aXZYlgevnhQYB09a
vZ/SMbJUGXNGahlCEewScyGN9dwwzeXZVgoxxTZtKRSXvS3aiUcZiNhLBD3rtjxnHnQAEw3Q
htqTZ/gzA64aPGtpePbALI7hgz93+Zn//p9SWsK0hwrYbKlHwVQpZUM+SsCWH8Gt93evbLEE
Xr7BtpQtl5AtJ9K7HumDaoT2xLKuIwZlJqUnWCsHIrRvpmJIGnfy1VAnminTlvso9bokdmLj
jFnr+27VQsS+Qcf1AgMBAAGjggK5MIICtTA0BggrBgEFBQcBAQQoMCYwJAYIKwYBBQUHMAGG
GGh0dHA6Ly9vY3NwLnZlcmlzaWduLmNvbTASBgNVHRMBAf8ECDAGAQH/AgEAMHAGA1UdIARp
MGcwZQYLYIZIAYb4RQEHFwEwVjAoBggrBgEFBQcCARYcaHR0cHM6Ly93d3cudmVyaXNpZ24u
Y29tL2NwczAqBggrBgEFBQcCAjAeGhxodHRwczovL3d3dy52ZXJpc2lnbi5jb20vcnBhMDQG
A1UdHwQtMCswKaAnoCWGI2h0dHA6Ly9jcmwudmVyaXNpZ24uY29tL3BjYTEtZzMuY3JsMA4G
A1UdDwEB/wQEAwIBBjBuBggrBgEFBQcBDARiMGChXqBcMFowWDBWFglpbWFnZS9naWYwITAf
MAcGBSsOAwIaBBRLa7kolgYMu9BSOJsprEsHiyEFGDAmFiRodHRwOi8vbG9nby52ZXJpc2ln
bi5jb20vdnNsb2dvMS5naWYwLgYDVR0RBCcwJaQjMCExHzAdBgNVBAMTFlByaXZhdGVMYWJl
bDQtMjA0OC0xMTgwHQYDVR0OBBYEFHlHYQhB/TgEokvntcz1Q/ZJKxH4MIHxBgNVHSMEgekw
geahgdCkgc0wgcoxCzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5WZXJpU2lnbiwgSW5jLjEfMB0G
A1UECxMWVmVyaVNpZ24gVHJ1c3QgTmV0d29yazE6MDgGA1UECxMxKGMpIDE5OTkgVmVyaVNp
Z24sIEluYy4gLSBGb3IgYXV0aG9yaXplZCB1c2Ugb25seTFFMEMGA1UEAxM8VmVyaVNpZ24g
Q2xhc3MgMSBQdWJsaWMgUHJpbWFyeSBDZXJ0aWZpY2F0aW9uIEF1dGhvcml0eSAtIEczghEA
i1t1VoRUhQsAz684SM6xpDANBgkqhkiG9w0BAQUFAAOCAQEAOU3PQZmBtakFtVI46TmEiWzk
NKha59hsCUwkGrpZpIc7cyHxk4HPv2hjWmf+NYUrocNdo0rCOhndMNbMTe/x0oGXylRaQ783
i3qOGY0PQ6iM8q9gsxWKs5WcPOCesyeYpDVyF+X8Kl2H04oNwtFFKvjA9KwqkzrVrhJwCOv7
O+J37OgrZDV2zbra4NHLFNZxWJu+1T59ttnoJMUkZkxdkR92sxc+fw3GIYkvsze4of9csm1J
3mVSQvsOiNLtSh2/S+P4zHL6SA5ljknI1viZmDu3lD4xcQaH+mxZUy7X3yvtX2MArBXtA7hV
FozGaAPnIqhzC7G8oNpSWN0KDn/BgjGCBOwwggToAgEBMIHyMIHdMQswCQYDVQQGEwJVUzEX
MBUGA1UEChMOVmVyaVNpZ24sIEluYy4xHzAdBgNVBAsTFlZlcmlTaWduIFRydXN0IE5ldHdv
cmsxOzA5BgNVBAsTMlRlcm1zIG9mIHVzZSBhdCBodHRwczovL3d3dy52ZXJpc2lnbi5jb20v
cnBhIChjKTA5MR4wHAYDVQQLExVQZXJzb25hIE5vdCBWYWxpZGF0ZWQxNzA1BgNVBAMTLlZl
cmlTaWduIENsYXNzIDEgSW5kaXZpZHVhbCBTdWJzY3JpYmVyIENBIC0gRzMCEAPiF4+NdMBt
RDxTa+/tAMswCQYFKw4DAhoFAKCCAs4wGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkq
hkiG9w0BCQUxDxcNMTEwNzI1MjAxNjI0WjAjBgkqhkiG9w0BCQQxFgQUw0knsQDYJgHVeYi7
D979Wl5VvtIwXwYJKoZIhvcNAQkPMVIwUDALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwDgYI
KoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0GCCqGSIb3DQMCAgEoMIIB
AwYJKwYBBAGCNxAEMYH1MIHyMIHdMQswCQYDVQQGEwJVUzEXMBUGA1UEChMOVmVyaVNpZ24s
IEluYy4xHzAdBgNVBAsTFlZlcmlTaWduIFRydXN0IE5ldHdvcmsxOzA5BgNVBAsTMlRlcm1z
IG9mIHVzZSBhdCBodHRwczovL3d3dy52ZXJpc2lnbi5jb20vcnBhIChjKTA5MR4wHAYDVQQL
ExVQZXJzb25hIE5vdCBWYWxpZGF0ZWQxNzA1BgNVBAMTLlZlcmlTaWduIENsYXNzIDEgSW5k
aXZpZHVhbCBTdWJzY3JpYmVyIENBIC0gRzMCEAPiF4+NdMBtRDxTa+/tAMswggEFBgsqhkiG
9w0BCRACCzGB9aCB8jCB3TELMAkGA1UEBhMCVVMxFzAVBgNVBAoTDlZlcmlTaWduLCBJbmMu
MR8wHQYDVQQLExZWZXJpU2lnbiBUcnVzdCBOZXR3b3JrMTswOQYDVQQLEzJUZXJtcyBvZiB1
c2UgYXQgaHR0cHM6Ly93d3cudmVyaXNpZ24uY29tL3JwYSAoYykwOTEeMBwGA1UECxMVUGVy
c29uYSBOb3QgVmFsaWRhdGVkMTcwNQYDVQQDEy5WZXJpU2lnbiBDbGFzcyAxIEluZGl2aWR1
YWwgU3Vic2NyaWJlciBDQSAtIEczAhAD4hePjXTAbUQ8U2vv7QDLMA0GCSqGSIb3DQEBAQUA
BIIBAI3sao1lw5kZ0tXVz9o+n+lj/Cb/si3b1CW6Dfi92F853fYml0R25b99mUDNp8Z0sUCm
53lEmCglyXb59FZSloRV5PjRxZnofGNwJ3igAOuyYpLwqQm+cnzzl6QuCu7hkjNK+pCTjsED
DDMFOZGFmTmo2QwMUjuwLIyU7Sn/XBt3KdKPfuot+BSxmRzhttd6/MyH/hYrc0LyUWKjgzBi
rocHVuKZTG9s5dnydfwgeNynC2/76o8cO2JHps5NnKOEhP/eJXzQR48fUhDMxuG+P4JCQLcu
e2uKOWQaXh5jIVKru/21CTSjdwU3LEDD9zvEkDREuf4+9xmMLO5xhzfY3fkAAAAAAAA=
--------------ms010508090701000606050905--



