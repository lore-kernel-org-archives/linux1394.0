Message-ID: <40585399.6000804@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: kernel 2.4.25 SBP2 and pcilynx cannot login to USB2/ieee1394
 combo chassis
References: <200402272036.i1RKaJiF020400@einhorn.in-berlin.de>	<1077919823.9789.8.camel@Yfandes>  <4040A009.9070506@ict.tuwien.ac.at> <1078023061.1236.6.camel@Yfandes>
In-Reply-To: <1078023061.1236.6.camel@Yfandes>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 05:34:07 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Panetta <mike@panetta.net>
Cc: Linux1394 User <linux1394-user@lists.sourceforge.net>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Today I did some tests with my pcilynx card and a sbp2 drive.
I found one mistake that can easily be done:
When using sbp2 with a pcilynx card, you have to enable the option 
"Enable Phys DMA support for SBP2 (Debug)". Then everything should work 
fine (at least it does for me).
I guess, that you disabled this option, didn't you?

Could someone add this to the FAQ on the website?

Manfred




