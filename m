Subject: Re: How to debug device with "Error parsing configrom" error?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36>
References: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36>
Message-Id: <1112122427.7631.19.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 29 10:55:25 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brian Wagener <brian@forceconstant.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2005-03-29 at 10:19 -0500, Brian Wagener wrote:
> I am working with some custom hardware, and currently get the following
> error "ieee1394: Error parsing configrom for node 0-00:1023", it is
> possible the config rom of the device has some values not standard, how
> can I turn debug on to see what is wrong, or force it to work.

First of all, do you have a hub? This is not unusual to see on hubs.
Secondly, you enable verbose debugging for IEEE 1394 in the kernel
config. In your next message, please indicate your kernel version and
ieee1394 version if different than kernel.





