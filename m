Message-ID: <47933618.5000403@s5r6.in-berlin.de>
Date: Sun, 20 Jan 2008 12:52:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] increase login orb reply timeout
References: <47916B89.2060900@redhat.com>
	<tkrat.53606c8d2165e248@s5r6.in-berlin.de>
In-Reply-To: <tkrat.53606c8d2165e248@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

Stefan Richter wrote:
> AVLAB 2.5" Drive Kit      (INIC-2430): mgt_ORB_timeout 10, ORB_size 8
> IOI FWB-IDE01AB           (INIC-2430): mgt_ORB_timeout 10, ORB_size 8
> 
> formac cdrw 16/10/40          (LSI ?): mgt_ORB_timeout 30, ORB_size 8
> SmartDisk VST Portable CD-R/W (LSI ?): mgt_ORB_timeout 30, ORB_size 8
> 
> Apple Mac mini    (OpenFirmware, x86): mgt_ORB_timeout 30, ORB_size 8
> 
> MacPower IceCube            (OXFW911): mgt_ORB_timeout 60, ORB_size 0
> MacPower IceCube 800        (OXUF922): mgt_ORB_timeout 60, ORB_size 8
> MacPower Igloo              (OXFW912): mgt_ORB_timeout 60, ORB_size 8
> Multipower Technology MP382 alias VulcanTech DualDrive 2nd gen
>                             (OXFW912): mgt_ORB_timeout 60, ORB_size 8
> 
> MacPower Prefect II          (PL3507): mgt_ORB_timeout 64, ORB_size 8
> 
> DViCO Momobay CX-1        (TSB42AA9 ): mgt_ORB_timeout 10, ORB_size 8
> DViCO Momobay FX-3A       (TSB42AA9A): mgt_ORB_timeout 10, ORB_size 8

Side note:  If anybody is ever going to implement an alternative to
physical DMA, he needs to inspect Unit_Characteristics.ORB_size, even if
it is unlikely that a target has a bigger value than 8 in there.
(struct sbp2_management_orb.request is 8 quadlets long.)
-- 
Stefan Richter
-=====-==--- ---= =-=--
http://arcgraph.de/sr/



