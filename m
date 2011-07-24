Message-ID: <4E2BC227.8080403@gatzka.org>
Date: Sun, 24 Jul 2011 08:56:39 +0200
From: Stephan Gatzka <stephan@gatzka.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC] Moved bus_reset_tasklet into a workqueue. Doing so
	code in bus_reset_work may now sleep.
References: <4E2B33C5.2080001@gatzka.org> <20110724000239.62f4ac61@stein>
In-Reply-To: <20110724000239.62f4ac61@stein>
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
	micalg=sha1; boundary="------------ms000306040009010506030002"
Reply-To: stephan@gatzka.org
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is a cryptographically signed message in MIME format.

--------------ms000306040009010506030002
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi!
>>    	node =3D kzalloc(sizeof(*node) + port_count * sizeof(node->ports[0]),
>> -		       GFP_ATOMIC);
>> +		       GFP_KERNEL);
>>    	if (node =3D=3D NULL)
>>    		return NULL;
>>
>
> This is not possible yet.  fw_node_create is currently called from a
> section that cannot sleep:
>
> 	fw_core_handle_bus_reset
> 		spin_lock_irqsave(&card->lock, flags);
> 		build_tree
> 			fw_node_create
> 		spin_unlock_irqrestore(&card->lock, flags);
You are definitely right. Sorry, I haven't seen it.


>> @@ -856,7 +857,7 @@ static __le32 *handle_ar_packet(struct ar_context
>> *ctx, __le32 *buffer)
>>    	 *
>>    	 * Alas some chips sometimes emit bus reset packets with a
>>    	 * wrong generation.  We set the correct generation for these
>> -	 * at a slightly incorrect time (in bus_reset_tasklet).
>> +	 * at a slightly incorrect time (in bus_reset_work).
>>    	 */
>>    	if (evt =3D=3D OHCI1394_evt_bus_reset) {
>>    		if (!(ohci->quirks&  QUIRK_RESET_PACKET))
>
> I'm wondering about that.  This quirk handling is subject to race
> conditions as it is, and deferring it to a workqueue job is going to make
> that worse.  However, I suppose it won't do too much harm to have the AR
> generation updated yet another tiny bit later.

Hm, this code is inside
static __le32 *handle_ar_packet(struct ar_context *ctx, __le32 *buffer)
I would say that this code is only called from the context_tasklet. I=20
only changed the comment.

Nevertheless, in some time we will test the 3.0 kernel on a large=20
firewire bus (upto 30 participants). Than we will get at least an=20
opinion if the bus reset handling is stable against races.

>
> An alternative would be to have three-stage selfIDcomplete handling:
> IRQ handler + tasklet + worklet.  But for now let's proceed with your
> proposed conversion to IRQ handler + worklet and get it tested.
>
>> @@ -3372,6 +3373,7 @@ static void pci_remove(struct pci_dev *dev)
>>    	struct fw_ohci *ohci;
>>
>>    	ohci =3D pci_get_drvdata(dev);
>> +	cancel_work_sync(&ohci->bus_reset_work);
>>    	reg_write(ohci, OHCI1394_IntMaskClear, ~0);
>>    	flush_writes(ohci);
>>    	fw_core_remove_card(&ohci->card);
>>
>
> This needs to go after the flush_writes.  Otherwise the irq_handler could
> be called right after the cancel_work_sync and schedule the work again.
>
Yep, my fault.

I've tested the patch code with a single TI OHCI firewire card. So=20
unfortunately, testing was not that thorough. I haven't so mach=20
-different- firewire equipment.


--------------ms000306040009010506030002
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
hkiG9w0BCQUxDxcNMTEwNzI0MDY1NjM5WjAjBgkqhkiG9w0BCQQxFgQUHRg5lV3lFc+lkyKZ
xqrY1W6TNeIwXwYJKoZIhvcNAQkPMVIwUDALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwDgYI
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
BIIBAGlVMxdAC5JZVeBeDD/Rx6x+PnodoQCaczmQz3GwNMg+usksS9xJciMHK+iPr5ruYOnZ
UClFgX7mjq+FHUIpoIA+ZyyaFVf9/BlA8ftrYDLfXrXguEa0ANJnvD8ttN6/hSpQgU8tVBFM
5yOGHnVysepzlmwNn+r4K76Cz79cOHntK6MS/JITSizTBQXH04dCsmyGoVyH7vx6pc73v3KN
vNcTfjPCDfc+uvofSaa9kMCWyblaHu2NE6kryIrcHFGUTWzgTiLMkFHCMW4TMraUZNOE1lob
ptOa7yHvLkoRr//9OdUa7PNiRpzzc/Lkn90yrM/OOty7sBq3zFd/h6GIenoAAAAAAAA=
--------------ms000306040009010506030002--



