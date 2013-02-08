Date: Fri, 08 Feb 2013 13:10:08 +0100
From: ralf.moder@kabelmail.de
Message-ID: <240e223e92524cb68e6f8ed5aa200d23@kabelmail.de>
Subject: Re: Re: function call fw_iso_resource_mange(..) (core-iso.c)
	doesnotreturn
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----701585E43AA84857AABD4E530F4F48BD"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

------701585E43AA84857AABD4E530F4F48BD
Content-type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Am 02.02.2013 18:02, schrieb Stefan Richter:

On Jan 30 Ralf Moder wrote:=20=20=20

Am 27.01.2013 16:56, schrieb Stefan Richter:=20=20=20

Not sure whether the following information ever made it to the list, probab=
ly not. On Dec 17 ralf.moder@kabelmail.de wrote:=20=20=20

I see neither a AT-req interrupt nor a AT-resp interrupt in case of failure=
. What i see is a bus reset after calling fw_iso_resource_manage(..). In th=
e good case (bandwidth allocation successful), i didn't see this bus reset.=
 Is it possible, that a bus reset at wrong time can cause this failure? Per=
haps wrong handling of such a bus reset? Or fw_send_request(..) don't recog=
nize this bus reset (generation change)? Ralf Moder=20=20=20

By seeing bus reset, do you mean you observe this bus reset with the bus an=
alyzer, or/and do you also get a subsequent self-ID-complete interrupt in f=
irewire-ohci?=20=20=20

Yes to all. If the deadlock occurs, i see a bus reset with our bus analyzer=
 and get a self-ID-complete interrupt.=20=20=20

Thanks for this information. In this case, the self-ID-complete handler (fi=
rewire-ohci's bus_reset_work() in global workqueue process context) is supp=
osed to send transaction completion notification to anything that queued a =
request shortly before or during the bus reset: If a request is queued befo=
re the ohci->generation =3D -1; /* prevent AT packet queueing */ of bus_res=
et_work() happens, it gets inserted into the AT DMA queue (unless it is a l=
ocal request in the current generation). From there, it will either be proc=
essed by the AT context_tasklet() due to an AT DMA IRQ event raised by the =
controller, or be processed by bus_reset_work() -> at_context_flush() -> co=
ntext_tasklet(). If a request is queued after the ohci->generation =3D -1; =
/* prevent AT packet queueing */ of bus_reset_work(), then the /* FIXME: Do=
cument how the locking works. */ if (ohci->generation !=3D packet->generati=
on) { if (packet->payload_mapped) dma_unmap_single(ohci->card.device, paylo=
ad_bus, packet->payload_length, DMA_TO_DEVICE); packet->ack =3D RCODE_GENER=
ATION; return -1; } branch of at_context_queue_packet() will be taken, the =
request won't be appended to the AT DMA, and at_context_transmit() will cal=
l the packet callback of the request with RCODE_GENERATION status. Yet neit=
her of this happens for you, so I am puzzled what we are still missing.=20=
=20=20=20

  Detailed investigations have revealed that:

 The deadlock occurs whenever several bus resets occur in rapid succession.=
 The self-id-complete interrupt is therefore repeatedly triggered and queue=
_work () is called. I have now printed the return value of queue_work () an=
d if this function returns 0, this leads to deadlock. 0 means that bus_rese=
t_work () could not be hooked into the queue because bus_reset_work () is f=
rom the previous self-id-complete interrupt still not completely gone throu=
gh and is still hanging in the queue.
 So if a fw_run_transaction () is interrupted by the current bus reset, but=
 the corresponding bus reset handler can not be hooked into the queue, it c=
ould come to a deadlock, right?
 Is it possible to run the bus_reset_work () in a tasklet, so that it can n=
ot be interrupted?

 Ralf Moder=

------701585E43AA84857AABD4E530F4F48BD
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="Windows-1252"

<div style=3D"margin: 5px;padding:0;font-family: Arial; font-size: 13px;"><=
div style=3D"margin: 5px; padding: 0px; font-family: arial; font-size: 13px=
;">
<div class=3D"moz-cite-prefix"></div>
<div class=3D"moz-cite-prefix">Am 02.02.2013 18:02, schrieb Stefan Richter:=
<br />
</div>
<blockquote type=3D"cite" cite=3D"mid:20130202180221.7175df8f@stein">
<pre>On Jan 30 Ralf Moder wrote:
</pre>
<blockquote type=3D"cite">
<pre>Am 27.01.2013 16:56, schrieb Stefan Richter:
</pre>
<blockquote type=3D"cite">
<pre>Not sure whether the following information ever made it to the list,
probably not.

On Dec 17 ralf.moder@kabelmail.de wrote:
</pre>
<blockquote type=3D"cite">
<pre>I see neither a AT-req interrupt nor a AT-resp interrupt in case of fa=
ilure.
What i see is a bus reset after calling fw_iso_resource_manage(..). In the
good case (bandwidth allocation successful), i didn't see this bus reset.
Is it possible, that a bus reset at wrong time can cause this failure?
Perhaps wrong handling of such a bus reset? Or fw_send_request(..) don't
recognize this bus reset (generation change)?

  Ralf Moder
</pre>
</blockquote>
<pre>By seeing bus reset, do you mean you observe this bus reset with the b=
us
analyzer, or/and do you also get a subsequent self-ID-complete interrupt
in firewire-ohci?
</pre>
</blockquote>
<pre>Yes to all. If the deadlock occurs, i see a bus reset with our bus=20
analyzer and get a self-ID-complete interrupt.
</pre>
</blockquote>
<pre>Thanks for this information.  In this case, the self-ID-complete handl=
er
(firewire-ohci's bus_reset_work() in global workqueue process context) is
supposed to send transaction completion notification to anything that
queued a request shortly before or during the bus reset:

If a request is queued before the
	ohci-&gt;generation =3D -1; /* prevent AT packet queueing */
of bus_reset_work() happens, it gets inserted into the AT DMA queue
(unless it is a local request in the current generation).  From there, it
will either be processed by the AT context_tasklet() due to an AT DMA IRQ
event raised by the controller, or be processed by bus_reset_work() -&gt;
at_context_flush() -&gt; context_tasklet().

If a request is queued after the
	ohci-&gt;generation =3D -1; /* prevent AT packet queueing */
of bus_reset_work(), then the
	/* FIXME: Document how the locking works. */
	if (ohci-&gt;generation !=3D packet-&gt;generation) {
		if (packet-&gt;payload_mapped)
			dma_unmap_single(ohci-&gt;card.device, payload_bus,
					 packet-&gt;payload_length, DMA_TO_DEVICE);
		packet-&gt;ack =3D RCODE_GENERATION;
		return -1;
	}
branch of at_context_queue_packet() will be taken, the request won't be
appended to the AT DMA, and at_context_transmit() will call the packet
callback of the request with RCODE_GENERATION status.

Yet neither of this happens for you, so I am puzzled what we are still
missing.
</pre>
</blockquote>
<blockquote type=3D"cite" cite=3D"mid:20130127165647.0b80d1e4@stein"><=
blockquote type=3D"cite">
<pre></pre>
</blockquote>
<pre></pre>
</blockquote>
<span style=3D"font-family: courier new; font-size: 13px;">Detailed investi=
gations have revealed that:<br />
<br />
The deadlock occurs whenever several bus resets occur in rapid
succession. The self-id-complete interrupt is therefore repeatedly
triggered and queue_work () is called. I have now printed the
return value of queue_work () and if this function returns 0, this
leads to deadlock. 0 means that bus_reset_work () could not be
hooked into the queue because bus_reset_work () is from the
previous self-id-complete interrupt still not completely gone
through and is still hanging in the queue.<br />
So if a fw_run_transaction () is interrupted by the current bus
reset, but the corresponding bus reset handler can not be hooked
into the queue, it could come to a deadlock, right?<br />
Is it possible to run the bus_reset_work () in a tasklet, so that
it can not be interrupted?<br />
<br />
Ralf Moder</span><br />
</div></div>=

------701585E43AA84857AABD4E530F4F48BD--




