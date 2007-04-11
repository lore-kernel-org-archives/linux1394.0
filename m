Message-ID: <461D7223.2040409@s5r6.in-berlin.de>
Date: Thu, 12 Apr 2007 01:41:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/5] Byteswap iso header so all headers are presented
	as be32.
References: <1176243080579-git-send-email-krh@redhat.com>	
	<461D6132.8030000@s5r6.in-berlin.de>
	<59ad55d30704111544g1f0f98adxdfc70be0c7b564f7@mail.gmail.com>
In-Reply-To: <59ad55d30704111544g1f0f98adxdfc70be0c7b564f7@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 4/11/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Patch 1, 2, 3, 5 committed to linux1394-2.6.git.
>> Am uneasy about that ->expecting_cc_ua = 1 thing.
> 
> Great, thanks.  The main motivation behind the fw-sbp2.c error
> handling patch was to add an agent reset to the error handler.  If you
> think moving the error handler around is a bad idea, let's just drop
> that, but I'd like to add the agent reset.

OK, I committed the one-line part.  Although somebody should someday
find out which of the handlers is the real one we always wanted... :-)

One more question:  sbp2_agent_reset's fw_send_request returns before
the write transaction was completed, doesn't it?  (IMO it would be
better if it slept until the transaction was completed or timed out.)
-- 
Stefan Richter
-=====-=-=== -=-- -==--
http://arcgraph.de/sr/



