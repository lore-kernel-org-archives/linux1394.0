Date: Mon, 18 Feb 2013 10:26:12 +0100
From: ralf.moder@kabelmail.de
Message-ID: <7e6fcf1708994ff59cda69676cfda22a@kabelmail.de>
Subject: Re: Re: function call fw_iso_resource_mange(..) (core-iso.c)
	doesnotreturn
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----9F44ABF0EF944BF68CE9C8141950837E"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net, stephan@gatzka.org

------9F44ABF0EF944BF68CE9C8141950837E
Content-type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Von: stefanr@s5r6.in-berlin.de
 Gesendet: 08.02.2013 15:52
 An: ralf.moder@kabelmail.de
 Kopie: linux1394-devel@lists.sourceforge.net;stephan@gatzka.org
 Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotr=
eturn

Am 08.02.2013 15:52, schrieb Stefan Richter:

On Feb 08 ralf.moder@kabelmail.de wrote:=20=20=20

Detailed investigations have revealed that: The deadlock occurs whenever se=
veral bus resets occur in rapid succession. The self-id-complete interrupt =
is therefore repeatedly triggered and queue_work () is called. I have now p=
rinted the return value of queue_work () and if this function returns 0, th=
is leads to deadlock.=20=20=20

Good catch. Thank you very much for this analysis.=20=20=20

0 means that bus_reset_work () could not be hooked into the queue because b=
us_reset_work () is from the previous self-id-complete interrupt still not =
completely gone through and is still hanging in the queue. So if a fw_run_t=
ransaction () is interrupted by the current bus reset, but the correspondin=
g bus reset handler can not be hooked into the queue, it could come to a de=
adlock, right?=20=20=20

It should not deadlock. I will need to look closer why this could happen.=
=20=20=20

Is it possible to run the bus_reset_work () in a tasklet, so that it can no=
t be interrupted?=20=20=20

It was originally implemented as a tasklet, but Stephan converted it to a w=
orklet. This change was released in kernel 3.2. It was necessary in order t=
o implement support of the Texas Instruments TSB41BA3D phy, which requires =
the self-ID-complete handler to call functions that may sleep.=20=20=20

I once changed the worklet again in a tasklet and the result: the deadlock =
no longer occurs Ralf Moder=

------9F44ABF0EF944BF68CE9C8141950837E
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="Windows-1252"

<div style=3D"margin: 5px;padding:0;font-family: Arial; font-size: 13px;"><=
br />
<hr />
Von: stefanr@s5r6.in-berlin.de<br />
Gesendet: 08.02.2013 15:52<br />
An: ralf.moder@kabelmail.de<br />
Kopie: linux1394-devel@lists.sourceforge.net;stephan@gatzka.org<br />
Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotre=
turn<br />
<hr />
<br />
<div class=3D"moz-cite-prefix">Am 08.02.2013 15:52, schrieb Stefan Richter:=
<br />
</div>
<blockquote type=3D"cite" cite=3D"mid:20130208155204.77facd86@stein">
<pre>On Feb 08 ralf.moder@kabelmail.de wrote:
</pre>
<blockquote type=3D"cite">
<pre>Detailed investigations have revealed that:

The deadlock occurs whenever several bus resets occur in rapid succession.
The self-id-complete interrupt is therefore repeatedly triggered and
queue_work () is called. I have now printed the return value of
queue_work () and if this function returns 0, this leads to deadlock.
</pre>
</blockquote>
<pre>Good catch.  Thank you very much for this analysis.

</pre>
<blockquote type=3D"cite">
<pre>0 means that bus_reset_work () could not be hooked into the queue beca=
use
bus_reset_work () is from the previous self-id-complete interrupt still
not completely gone through and is still hanging in the queue.

So if a fw_run_transaction () is interrupted by the current bus reset,
but the corresponding bus reset handler can not be hooked into the queue,
it could come to a deadlock, right?
</pre>
</blockquote>
<pre>It should not deadlock.  I will need to look closer why this could hap=
pen.

</pre>
<blockquote type=3D"cite">
<pre>Is it possible to run the bus_reset_work () in a tasklet, so that it c=
an
not be interrupted?
</pre>
</blockquote>
<pre>It was originally implemented as a tasklet, but Stephan converted it t=
o a
worklet.  This change was released in kernel 3.2.  It was necessary in
order to implement support of the Texas Instruments TSB41BA3D phy, which
requires the self-ID-complete handler to call functions that may sleep.
</pre>
</blockquote>
<pre><span lang=3D"en" id=3D"result_box"><span class=3D"hps">I once</span> =
<span class=3D"hps">changed</span> <span class=3D"hps">the</span> <span cla=
ss=3D"hps">worklet</span> <span class=3D"hps">again</span> <span class=3D"h=
ps">in</span> <span class=3D"hps">a tasklet</span> <span class=3D"hps">and<=
/span> <span class=3D"hps">the result</span>: <span class=3D"hps">the</span=
> <span class=3D"hps">deadlock</span> <span class=3D"hps">no longer occurs<=
/span></span></pre>
Ralf Moder</div>=

------9F44ABF0EF944BF68CE9C8141950837E--




