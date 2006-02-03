Subject: Re: [RFC 4/4] firewire: add mem1394
From: Andy Wingo <wingo@pobox.com>
In-Reply-To: <1138920185.3621.24.camel@localhost>
References: <1138919238.3621.12.camel@localhost>
	 <1138920185.3621.24.camel@localhost>
Message-Id: <1138966521.4914.42.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  3 03:41:05 2006
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Hi Johannes,

On Thu, 2006-02-02 at 23:43 +0100, Johannes Berg wrote:
> +	spin_lock(&dev_list_lock);

Stupid question: are you sure that something coming from an interrupt
handler won't try to grab this lock? For example from a cable unplug?

Regards,
-- 
Andy Wingo
http://wingolog.org/




