Date: Sat, 24 Aug 2013 12:34:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: About libraw1394
Message-ID: <20130824123418.2f11805c@stein>
In-Reply-To: <CAKx5OMaUKB5M6vq54-9i-kcyvAtGoeguKK5Ou4pdK3AbLQZicg@mail.gmail.com>
References: <CAKx5OMabs34LxGbCT2HmO2BDSubbB4YfZehEj5WE1U9_jRWJbg@mail.gmail.com>
	<20130824115735.71a579d5@stein>
	<CAKx5OMaUKB5M6vq54-9i-kcyvAtGoeguKK5Ou4pdK3AbLQZicg@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Romanov <blueboar2@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 24 Vladimir Romanov wrote:
> I patched it, by append 'errno = 0' here
> if (fw_handle) { handle->is_fw = 1; handle->mode.fw = fw_handle; errno = 0;
> return handle; }
> 
> in dispatch.c.
> 
> But i don't know, if it is the right way.

I tend to think that first and foremost the client code needs to be fixed
(dumpiso, sendiso).

But maybe we should change libraw1394 itself similar to how you did, as
a workaround for the case that somebody is faced with an old libraw1394
based application with such a bug but cannot easily get the application
fixed, e.g. because there is no source code available.

I will be sending another RFC patch for review by the mailinglist
subscribers.
-- 
Stefan Richter
-=====-===-= =--- ==---
http://arcgraph.de/sr/



