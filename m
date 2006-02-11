From: Andrew Morton <akpm@osdl.org>
Subject: Re: 2.6.16-rc2-mm1 -- BUG: warning at
 drivers/ieee1394/ohci1394.c:235/get_phy_reg()
Message-Id: <20060211010306.796cd1e2.akpm@osdl.org>
In-Reply-To: <43EDA546.7020103@s5r6.in-berlin.de>
References: <a44ae5cd0602101207s4b2d61d7nc6705067b7913322@mail.gmail.com>
	<20060210122131.4b98cfb4.akpm@osdl.org>
	<1139624931.19342.46.camel@mindpipe>
	<20060210203715.57b39b0d.akpm@osdl.org>
	<43EDA546.7020103@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 11 01:04:03 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: rlrevell@joe-job.com, miles.lane@gmail.com, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, davej@redhat.com

Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>
> BTW, why not swap the order of expressions:
>  		WARN_ON(!(warned++) && in_irq()); 	\

Because then it'd generate a warning every 4 billionth time through.



