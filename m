Message-ID: <4415D9BE.8070400@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Patch proposal ("cycle too long" problem)
References: <200603131929.06692.jeanbaptiste@maunakeatech.com>
In-Reply-To: <200603131929.06692.jeanbaptiste@maunakeatech.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 13 12:49:04 2006
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jean-Baptiste MUR <jeanbaptiste@maunakeatech.com>
Cc: linux1394-devel@lists.sourceforge.net

Jean-Baptiste MUR wrote:
...
> Sometimes, the software hungs on the data received request function=20
> (dc1394_dma_capture for those who know the library). After some=20
> investigation, I saw that the PC stops sending the "cycle start" packet w=
hen=20
> the problem happens. After more investigation, I discovered that the "cyc=
le=20
> master" bit of the OHCI interface was reseted due to a "cycle too long" e=
vent=20
> causing then the stop of the emission of the cycle start packet.
> I have tried to know why this (cycle too long) event occures and I really=
=20
> don't know.

Perhaps the total time of isochronous traffic during a cycle exceeded=20
the maximum allowed amount. All isochronous talkers together must not=20
utilize the bus longer than 100=B5s per cycle. This can only be assured by=
=20
all applications voluntarily performing the bandwidth allocation procedure.

However there may be other causes besides exceeded bandwidth. Were there=20
bus resets right before "cycle too long" events happened?

> To correct the problem I have done a small patch which modifies the=20
> "ohci1394.c" file to manage the "cycle too long" interrupt and then re-en=
able=20
> the the "cycle master" bit when this event occures. It works very well on=
 my=20
> PC and on those of my colleagues and so I would like to share.
> I don't think (but I can be mistaken) that this modification will introdu=
ce=20
> some problem in the ieee1394 family driver, because it only adds manageme=
nt=20
> of a feature which was not managed before (the cycle too long interrupt w=
as=20
> not activated).

The "cycle too long" condition is a real failure condition which is to=20
be reported from the bus management layer to the application layer as=20
per IEEE 1394 clause 8.2.3. Of course we don't implement clause 8.2.3 in=20
its entirety (Serial Bus event indication service). But we should at=20
least print a message to the kernel log before automatically enabling=20
the cycle master bit.

Other than that, your proposal seems valid to me. I think re-enabling=20
the flag automatically comes closer to what we want than be forced to=20
unload and reload the ohci1394 driver.

> I have never proposed some patch to community before (some sort of first =
time=20
> experience ;-) ), so I don't really know how to do this ...

Except for patches which are certain to receive further discussion and=20
modifications, send patches with a short explanation and with a=20
Signed-off-by line as explained in linux/Documentation/SubmittingPatches.

> --- linux_non_patched/drivers/ieee1394/ohci1394.c	2006-02-16 15:43:49.000=
000000 +0100
> +++ linux/drivers/ieee1394/ohci1394.c	2006-02-16 14:38:41.000000000 +0100
> @@ -575,6 +575,7 @@
>  		  OHCI1394_reqTxComplete |
>  		  OHCI1394_isochRx |
>  		  OHCI1394_isochTx |
> +		  OHCI1394_cycleTooLong |
>  		  OHCI1394_cycleInconsistent);

This won't apply as-is to the latest linux1394 development code.=20
Although this can be rather easily resolved by manual intervention when=20
applying the patch, it would certainly be helpful if you generate the=20
diff against Jody's development tree from=20
http://www.kernel.org/git/?p=3Dlinux/kernel/git/scjody/ieee1394.git or=20
against the latest -mm patched kernel. BTW, something very close to the=20
latest 1394 drivers but embeddable into "older" kernels is available at=20
http://me.in-berlin.de/~s5r6/linux1394/updates/.

>=20=20
>  	/* Enable link */
> @@ -2329,6 +2330,16 @@
>=20=20
>  	DBGMSG("IntEvent: %08x", event);
>=20=20
> +	if (event & OHCI1394_cycleTooLong) {
> +		DBGMSG("OHCI1394_cycleTooLong");

I suggest
		if(printk_ratelimit())
			PRINT(KERN_WARN, "isochronous cycle too long");
		else
			DBGMSG("OHCI1394_cycleTooLong");

instead of the simple debug macro.

> +		/* If this event occurs, the host stops sending cycle start=20
> +		 * packets because the "cycle master" bit of the "link control"=20
> +		 * register was reseted. We try to reactivate the "cycle master" bit. =
*/

IMO this comment is unnecessary. The openly available OHCI spec is clear=20
about what happens to the LinkControl.CycleMaster flag.

> +		reg_write(ohci, OHCI1394_LinkControlSet, OHCI1394_LinkControl_CycleMas=
ter);
> +
> +		event &=3D ~OHCI1394_cycleTooLong;
> +	}
> +
>  	if (event & OHCI1394_unrecoverableError) {
>  		int ctx;
>  		PRINT(KERN_ERR, "Unrecoverable error!");

Furthermore, I suggest to move the code block for OHCI1394_cycleTooLong=20
further down near the block for OHCI1394_cycleInconsistent due to its=20
similarity.

Thanks for pointing out the issue and for submitting the patch. I=20
suppose there may have been a number of people who encountered "cycle to=20
long" conditions too but never realized its nature.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- --=3D=3D -=3D=3D-=3D
http://arcgraph.de/sr/



