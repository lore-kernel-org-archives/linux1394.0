Subject: Re: Camera sync
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <420C93B5.3060207@informatik.uni-bremen.de>
References: <Pine.LNX.4.58.0502101304480.26004@indigo.cs.yorku.ca>
	 <1108100498.1825.4.camel@spiff> <420C93B5.3060207@informatik.uni-bremen.de>
Message-Id: <1108466360.2433.73.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 15 03:22:55 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-02-11 at 12:15 +0100, Arne Caspari wrote:

> External triggering usually does not reach the frame rate you can 
> achieve in streaming mode. With external triggering, the frame rate is 
> usually ( camera FPS - integration time ) so you mostly only reach 15 
> FPS with standard cameras instead of 30 FPS.

IIRC you can get 30fps with external triggering on some cameras (Point
Grey and AVT come in mind).

> I would not recommend the broadcast method since I would expect the 
> camera timings differ slightly over time due to component tolerances.

Yes, extra care should be taken with this function. It is only valid for
a short period of time since the clocks are not sync'ed with a PLL.

Damien

-- 
  _    Damien 'Takahara' Douxchamps
 ('-   Post-doctoral investigator
 //\   Image Processing Group, Nara Institute of Science and Technology
 V_/_  http://chihara.aist-nara.ac.jp/





