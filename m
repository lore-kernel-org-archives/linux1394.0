Subject: Re: [PATCH] Re: incorrect "unsolicited response packet received"
	on connection
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050113191904.GF25389@conscoop.ottawa.on.ca>
References: <b2971d463d6eb2f2641fa7e38b9d157a@localhost>
	 <20050111212832.GJ17120@conscoop.ottawa.on.ca>
	 <20050113191904.GF25389@conscoop.ottawa.on.ca>
Message-Id: <1105678714.7830.85.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 13 21:01:18 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <linux1394@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2005-01-13 at 14:19 -0500, Jody McIntyre wrote:
> Sets the sendtime of a packet _before_ adding it to pending_packet_queue,
> to prevent premature expiry (which leads to "unsolicited response packet"
> errors, among other things).
applied





