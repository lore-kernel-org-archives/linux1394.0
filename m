From: Ryan Emge <ryan.emge@securearchitecture.com>
Subject: RAW1394 with KINO
Message-Id: <20050506213845.10646a2e.ryan.emge@securearchitecture.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 18:58:45 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1


Ben,

Hello. I just upgraded my kernel to 2.6.11 and now raw1394 doesn't work with KINO. What kind of fix is there to remedy this problem ASAP? Thanks.

This device worked perfectly in 2.4

ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
ACPI: PCI interrupt 0000:02:01.2[A] -> GSI 11 (level, low) -> IRQ 11
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[11]  MMIO=[f8fff000-f8fff7ff]  Max Packet=[2048]
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0050c5004e545301]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[364fc0003c2f4041]
ieee1394: unsolicited response packet received - no tlabel match
ieee1394: raw1394: /dev/raw1394 device initialized
video1394: Installed video1394 module


- - Ryan



			 |	
			 |  Ryan O. Emge
       			 |
			 | 	                   
   Secure Architecture	 |  http://www.securearchitecture.com
			 | 
			 |
			 |  "Transparent Security through Architecture & Design"
			 |

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.4 (GNU/Linux)

iD8DBQFCfBwlcVRRchMmUbkRAokHAJ42ZN+iQDH6f2ldCy0XRecsXikeswCeNSVX
BhdEfuJMAeVf1eC6jDxwFXQ=
=+bwh
-----END PGP SIGNATURE-----



