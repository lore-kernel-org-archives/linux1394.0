From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [Jackit-devel] alsa pcm_jack plugin
Message-ID: <20030228171450.A27939@morpheus>
References: <20030228164457.A27769@morpheus> <NDBBLGIKBJENLAMOLFHGMEDEBJAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMEDEBJAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Fri, Feb 28, 2003 at 02:00:55PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 14:16:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (mknecht@controlnet.com) wrote:
>    I wanted to ask whether libiec61883 is capable of creating packet
> streams for transmission, or whether it only handles the reception
> side. I understood that Manfred's app was a player (I.e. - receiving
> packets and sending them to a sound card) but in our case we need to
> send and receive.

Yes, the plan is for libiec61883 to handle both transmission and
reception.

Reception is generally a lot easier to implement than transmission for
61883-based protocols.

Regards,
Dan




