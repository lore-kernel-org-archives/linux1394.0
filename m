Message-ID: <40198FE9.2040500@york.ac.uk>
From: Phillip Michael Jordan <pmj110@york.ac.uk>
MIME-Version: 1.0
Subject: Re: [PATCH] Re: OHCI and "unsolicited response packet received"
References: <20040127035405.61552.qmail@web40603.mail.yahoo.com>	 <1075221610.14283.23.camel@stevek.sncorp.intranet.com>	 <1075316459.6592.49.camel@stevek.sncorp.intranet.com>	 <40194762.9080703@york.ac.uk>	 <1075403083.6592.103.camel@stevek.sncorp.intranet.com>	 <401982A3.1080701@york.ac.uk> <1075417355.6592.116.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1075417355.6592.116.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 10:52:22 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:

> You have a lot of bus resets in your log (6 resets within 3 seconds). 
> That's a pretty bad sign to begin with.  Your sbp2 device appears to be
> node 0xffc0 in the logs.  The selfid packets indicate that it is the
> source of the bus resets.

right.

> I'm not familiar with the SBP2 protocol, so I don't know all the
> conditions under which sbp2 devices are supposed to issue bus reset.  My
> guess is that either the sbp2 device is getting stuck in a situation
> where it thinks it should issue a bus reset, or you may have a
> cabling/connector problem.

I very much doubt it's a problem with the cables or connectors, as the 
same devices work fine in other combinations.

> All the "unsolicited messages" do appear to be truly unsolicited.

On the plus side, that means your code seems to work, at least in my 
case. Yay.

Thanks for the help,
Phil




