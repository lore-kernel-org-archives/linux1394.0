Date: Mon, 28 May 2012 13:01:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/3 RFC] firewire: ohci: skip regAccessFail checks on
	Agere and VIA controllers
Message-ID: <20120528130152.04ed0ab8@stein>
In-Reply-To: <4FC350AF.3090809@ladisch.de>
References: <20120527171402.4085250a@stein> <20120527171819.1be65863@stein>
	<4FC25F0B.9030205@ladisch.de> <20120528022358.2985abea@stein>
	<4FC350AF.3090809@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

On May 28 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > OHCI 1.1 on the other hand is pretty clear:  According to the 1.1
> > spec, there is no way for software to know when SClk goes on (which is
> > insane),
> 
> IEEE1394-2008 17.2.1:
> | The PHY shall insure that no more than 10 ms elapse from the
> | reassertion of LPS until the interface is reset.

This was also already required by 1394a-2000.  Though the JMicron related
comment in the source shows that we cannot rely on it.  Admittedly it is
a three-tiered problem:  Software instructs the link to signal LPS to the
PHY, link initiates PHY--link interface reset, PHY performs interface
reset, link detects completion of interface reset... software sits there
and waits until the PHY and the link are both done.

(Though as Ayan already established, just waiting is not enough in case of
at least the sub-issue of getting regAccessFail after Cycle Timer access.)
-- 
Stefan Richter
-=====-===-- -=-= ===--
http://arcgraph.de/sr/



