Subject: Re: [Jackit-devel] alsa pcm_jack plugin
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030228164457.A27769@morpheus>
References: <NDBBLGIKBJENLAMOLFHGCEPFBIAB.mknecht@controlnet.com>
	 <1046379477.8739.99.camel@insanity.tek.net>
	 <20030227183332.A25698@morpheus>
	 <1046434530.8806.149.camel@insanity.tek.net>
	 <1046437548.1264.11.camel@Godzilla>  <20030228164457.A27769@morpheus>
Message-Id: <1046543058.8807.412.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  1 10:28:25 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-28 at 21:44, Dan Maas wrote:

> I don't really see the need for that, but you could probably do it
> using libiec61883...

> Second, it throttles the rate of data transmission using a ratio
> algorithm. (e.g. for a given audio format, the proper data rate might
> be something like 1 and 3/4ths packets per 1394 cycle - libiec61883's
> throttling algorithm will send one packet on some cycles, and two
> packets on some cycles, to achieve an average rate of 1.75 packets/cycle).

I see.  In that case, it probably would be best to let the amdtp stuff
deal with putting the data on the wire.

Bob

-- 
Bob Ham <rah@bash.sh>




