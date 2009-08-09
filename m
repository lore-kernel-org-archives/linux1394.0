Message-ID: <4A7F3078.6060900@s5r6.in-berlin.de>
Date: Sun, 09 Aug 2009 22:24:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
	<708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
	<C9125482-50F8-48A6-962A-25D49F64AC04@mhlabs.com>
In-Reply-To: <C9125482-50F8-48A6-962A-25D49F64AC04@mhlabs.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

B.J. Buchalter wrote:
> 
> On Aug 5, 2009, at 5:18 PM, B.J. Buchalter wrote:
>> If you need any more information, or want me to check anything in
>> specific, please let me know -- I'd be happy to do it. I am compiling
>> the kernel for this machine, so I can add extra logging to sbp2 if
>> required.
> 
> I updated to Linus's git tree: 2.6.31-rc5-00381-g7b2aa03-dirty
> 
> I re-tested the SBP2 issue that I reported earlier in this thread, and 
> while it still does not work, the behavior is a little different:
> 
> This is what I get in dmseg now:
> 
> [   10.950196] firewire_ohci: Added fw-ohci device 0000:00:0f.0, OHCI version 1.10
> [   11.454716] firewire_core: created device fw0: GUID 003095a2100000b0, S800
> [   11.468981] firewire_core: created device fw1: GUID 000759030000ffff, S400
> [   11.483972] firewire_core: created device fw2: GUID 0090a950000a03be, S400
> [   11.490988] firewire_core: phy config: card 0, new root=ffc2, gap_count=7
>  ** modprobe firewire-sbp2 here **
> [  157.328380] scsi4 : SBP-2 IEEE-1394
> [  157.332122] firewire_sbp2: Workarounds for fw2.0: 0x2 (firmware_revision 0x000223, model_id 0x000000)
> [  157.546560] firewire_sbp2: fw2.0: logged in to LUN 0000 (0 retries)
> [  178.846054] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  188.850023] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  188.854818] scsi 4:0:0:0: Device offlined - not ready after error recovery
> [  190.858028] firewire_sbp2: fw2.0: orb reply timed out, rcode=0x11
> [  251.210129] firewire_core: phy config: card 0, new root=ffc2, gap_count=7
> [  256.217966] firewire_sbp2: fw2.0: orb reply timed out, rcode=0x11
> [  261.221958] firewire_sbp2: fw2.0: orb reply timed out, rcode=0x11
> [  266.425959] firewire_sbp2: fw2.0: orb reply timed out, rcode=0x11
> [  271.630009] firewire_sbp2: fw2.0: orb reply timed out, rcode=0x11
> [  271.834457] firewire_core: ERROR - corrupt request received - 8411f5de ffc26110 ffc00001
> [  271.842712] firewire_sbp2: fw2.0: logged in to LUN 0000 (4 retries)
> [  271.851194] firewire_core: ERROR - corrupt request received - 84119c3f ffc26110 ffc00001
> [  271.859655] scsi 4:0:0:0: Direct-Access-RBC WD       1600JB External  2.23 PQ: 0 ANSI: 4
> [  271.874029] firewire_core: ERROR - corrupt request received - 84519cc5 ffc26110 ffc00001
> [  271.883182] sd 4:0:0:0: Attached scsi generic sg1 type 14
> [  301.881971] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  301.886862] firewire_core: ERROR - corrupt request received - 84519dca ffc26110 ffc00001
> [  332.030022] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  332.034914] firewire_core: ERROR - corrupt request received - 84515e31 ffc26110 ffc00001
> [  363.029896] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  373.033843] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  373.038639] sd 4:0:0:0: Device offlined - not ready after error recovery
> [  373.045437] sd 4:0:0:0: rejecting I/O to offline device
> [  373.050736] sd 4:0:0:0: rejecting I/O to offline device
> [  373.056011] sd 4:0:0:0: [sdb] READ CAPACITY failed
> [  373.060819] sd 4:0:0:0: [sdb] Result: hostbyte=0x01 driverbyte=0x00
> [  373.067145] sd 4:0:0:0: [sdb] Sense not available.
> [  373.071983] sd 4:0:0:0: rejecting I/O to offline device
> [  373.077257] sd 4:0:0:0: [sdb] Write Protect is off
> [  373.082129] sd 4:0:0:0: [sdb] Mode Sense: 00 00 00 00
> [  373.082156] sd 4:0:0:0: rejecting I/O to offline device
> [  373.087422] sd 4:0:0:0: [sdb] Asking for cache data failed
> [  373.092926] sd 4:0:0:0: [sdb] Assuming drive cache: write through
> [  373.099413] sd 4:0:0:0: [sdb] Attached SCSI disk
> [  400.557586] sd 4:0:0:0: [sdb] Stopping disk
> [  431.029802] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  441.033774] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  441.038564] sd 4:0:0:0: Device offlined - not ready after error recovery
> [  472.029847] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  472.034740] firewire_core: ERROR - corrupt request received - 8451c3af ffc26110 ffc00001
> [  503.029730] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  513.033704] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  513.038500] sd 4:0:0:0: Device offlined - not ready after error recovery
>  ** physically disconnect drive here **
> [  518.178076] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  544.029687] firewire_sbp2: fw2.0: sbp2_scsi_abort
> [  544.034473] sd 4:0:0:0: Device offlined - not ready after error recovery
> [  544.041366] sd 4:0:0:0: [sdb] START_STOP FAILED
> [  544.045942] sd 4:0:0:0: [sdb] Result: hostbyte=0x02 driverbyte=0x00
> [  544.052482] firewire_sbp2: released fw2.0, target 4:0:0
> 
> ----
> 
> This drive still works properly with the same hardware with the ieee1394 
> stack loaded.
> 
> BTW, in case it is important, the OHCI part in this system is:
> 
> FireWire (IEEE 1394): Texas Instruments TSB82AA2 IEEE-1394b Link Layer 
> Controller (rev 01)
> 
> Again, I am happy to add extra logging (with a little direction) to see 
> where it is going south...

Interesting log.  This is the PPC box, right?  Is it a PPC-32 or -64 
kernel?  What's the PAGE_SIZE of this kernel?

I think the most likely culprit here is firewire-ohci's asynchronous 
request receive DMA.  Actually, it partially works for you; occasionally 
you get login status and at one point even good status and data of the 
SCSI Inquiry request... and intermittently there is garbage.  The 
"corrupt request received" log messages show one excess quadlet inserted 
at the beginning.  (ffc26110 should be p->header[0].)  We need to have a 
look at the AR Req tasklet.
-- 
Stefan Richter
-=====-==--= =--- -=--=
http://arcgraph.de/sr/



