Subject: Re: A solution for bus resets
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041213.082657.112626482.ppercot@free.fr>
References: <20041213.082657.112626482.ppercot@free.fr>
Message-Id: <1103902547.3839.16.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 07:47:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Patrick Percot <ppercot@free.fr>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-12-13 at 08:26 +0100, Patrick Percot wrote:
> +		interruptible_sleep_on_timeout(&reset_wait_queue, 0.2 * HZ);

This call is deprecated. In my working copy, I replaced it with

wait_event_interruptible_timeout(reset_wait_queue, 0, HZ/20);

Can you see if that works ok for you because I have not determined a
reliable test case for this in my environment?





