Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1046317243.2297.12.camel@Godzilla>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se>
	 <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
	 <20030226221244.A23412@morpheus>  <1046317243.2297.12.camel@Godzilla>
Message-Id: <1046318432.1894.66.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 20:14:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 22:40, Mark Knecht wrote:
> in 1394 is that nothing in the Iso area is supposed to be effected by a
> bus reset. It is technically NOT and error case, but rather a situation
> we are supposed to deal with. The IRM doesn't change, or not
> immediately.

Really? It is my understanding IRM does change, but I don't understand
what you mean by "not immediately."

> Cycle Master doesn't change, or at least not immediately.
> Channels are still valid for at least one second. Cycle count goes on,

It is my understanding, channels are not valid because the IRM changes
and even if it does not change, the IRM registers are cleared. I can
confirm that this does happen even if ohci1394 is not the IRM. Again, I
am not sure what you mean by "still valid for at least one second."

If there is latency with respect to IRM and its register state, and it
eventually always changes, then what's the point? You will eventually
have to stop iso, re-perform the connection management, and commence iso
activity anyway, right? IEC 61883-1 CMP even describes things that must
be done for broadcast connections (set broadcast connection count on
plugs) and that begins with resource allocation at the IRM. 









