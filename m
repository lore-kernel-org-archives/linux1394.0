From: Jarek Poplawski <jarkao2@gmail.com>
Subject: Re: [PATCH 0/7] convert semaphore to mutex in struct class
Message-ID: <20080103074132.GA2000@ff.dom.local>
References: <20080103055019.GA4885@darkstar.te-china.tietoenator.com>
	<20080103070609.GA1677@ff.dom.local>
	<20080103072404.GB1677@ff.dom.local>
	<a8e1da0801022321u236d5f23ub6b5b8b61ebea505@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <a8e1da0801022321u236d5f23ub6b5b8b61ebea505@mail.gmail.com>
Date: Thu, 03 Jan 2008 07:35:41 -0000
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dave Young <hidave.darkstar@gmail.com>
Cc: James.Bottomley@hansenpartnership.com, dbrownell@users.sourceforge.net, rtc-linux@googlegroups.com, linux-scsi@vger.kernel.org, a.zummo@towertech.it, peterz@infradead.org, gregkh@suse.de, linux-kernel@vger.kernel.org, david-b@pacbell.net, krh@redhat.com, stefanr@s5r6.in-berlin.de, stern@rowland.harvard.edu, cbou@mail.ru, khali@linux-fr.org, spi-devel-general@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, dwmw2@infradead.org, davem@davemloft.net, i2c@lm-sensors.org

On Thu, Jan 03, 2008 at 03:21:36PM +0800, Dave Young wrote:
...
> I don't know if there's other possible warning places with this mutex
> or not,  if you have any ideas about this, please tell me.

I think lockdep is just to tell such things. So, the question is, how
much it was tested already, because if there are many warnings
reported e.g. after merging to -mm, then this could be better to re-do
it this other way... But, I hope this will not be necessary.

Jarek P.



