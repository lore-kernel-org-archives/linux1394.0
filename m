Message-ID: <466B238C.7040402@s5r6.in-berlin.de>
Date: Sun, 10 Jun 2007 00:02:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Implement suspend/resume PCI driver hooks.
References: <11805663954198-git-send-email-krh@redhat.com>	
	<465F195F.4010400@s5r6.in-berlin.de>
	<59ad55d30705311439v3337c433sdde494bce568221@mail.gmail.com>
In-Reply-To: <59ad55d30705311439v3337c433sdde494bce568221@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote on 2007-05-31:
> On 5/31/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> One side
>> effect of these errors is that fw-sbp2 (or whatever) sometimes makes the
>> console unresponsive for a while.  Maybe fw-sbp2 sleeps in the context
>> of the shared workqueue when trying to log in; I have to look into this
>> sometime.
> 
> It does, when waiting for the management orb to finish, it just blocks
> in a wait_for_completion.  Since input events also goes through the
> keventd, that'll block those for a while.

scsi_add_device() can block really long too.

> We should probably fix that.

We have to.
-- 
Stefan Richter
-=====-=-=== -==- -=--=
http://arcgraph.de/sr/



