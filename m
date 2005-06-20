Subject: Re: xmit isoch hangs
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <732b4ec720bf43261be6f4e530e0dc3c@key.net>
References: <f3cb67fb75f7331c3fe340244a181032@key.net>
	 <1119291019.4917.27.camel@kino.dennedy.org>
	 <732b4ec720bf43261be6f4e530e0dc3c@key.net>
Message-Id: <1119303878.4917.46.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 20 14:53:37 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2005-06-20 at 14:22 -0700, Travis Griggs wrote:

> So, the interesting thing about this stream.... my xmit stream from the 
> Linux box is only interested in a 4kHz data rate, so we play games with 
> the length and tag every other cycle to acheive this, but it STILL 
> produces a packet of some sort each cycle.
> 
> But these other devices, they produced them intermittently (I can't 
> even really simulate this with the driver as is). Is that really legal? 

Yes, it is legal according to IEEE 1394 to not send on cycle start;
however, it is not legal according to IEC 61883 CIP (Common Isochronous
Protocol), which is what rawiso implementation is biased toward in
design. However, if the device is a cycle master, then it still must
generate cycle start on 8KHz to be legal and interoperable. I would be
very surprised if it was not compliant in that regard.

> The other question is something in the last set of packets there. The 
> whole sending packets of 0 length on channel 16 is an "interesting" 
> aspect of these devices. Sometimes, it's possible that we get multiple 
> 0 length packets on channel 16, all from different devices. Is that 
> legal? Or would it maybe violate some sort of state machine in the 
> driver?

While technically possible (and legal I suppose), it's not advisable to
do that because it can produce corrupt streams. However, I do not expect
it to cause a problem with Linux 1394 iso transmission.





