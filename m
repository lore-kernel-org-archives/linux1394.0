Subject: Re: FW: Re: dv1394 code question
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <BAY101-F379665DA6CE1C38459D762FDA30@phx.gbl>
References: <BAY101-F379665DA6CE1C38459D762FDA30@phx.gbl>
Message-Id: <1103597005.5832.71.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 20 18:53:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ming lei <lei_ming@hotmail.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-12-21 at 00:22 +0000, ming lei wrote:
> I havent got much time to check libiec61883 with libraw1394 carefully. From 
> what in your mind, what's the reason that you think libiec61883 w/ 
> libraw1394 can avoid packet buffer overrun in the situation I described 
> earlier?

I do not exactly understand the situation you described earlier since
English is so poor for describing very technically detailed scenarios.
However, we know dv1394 fails to protect integrity under certain
conditions, it seemed you thought of some condition under which the
dv1394 receive algorithm fails, and so I simply agreed that you found a
possible condition. I honestly do not know why dv1394 is not perfect,
and I have given it the priority it needs due to prioritization of my
many projects and availability of rawiso. I am quite sure rawiso does
not suffer the same flaw since I did not write it and Dan Maas did ;-) 





