Subject: Re: Status of a raw1394handle_t handle
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <873cf2cboq.fsf@hurin.monom.org>
References: <873cf2cboq.fsf@hurin.monom.org>
Message-Id: <1063632121.21407.12.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 15 06:22:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@gmx.ch>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2003-09-12 at 10:40, Daniel Wagner wrote:

> Is there a way to find out which status a raw1394handle_t is?  The
> problem I have in my applicaiton is that raw1394_loop_iterate is
> called in a helper thread which doesn't do anything besides calling
> raw1394_loop_iterate.  It would be very convenient if would be
> possible the check if the handle is still open.  In short I'd like to
> have something like this:
> 
> while (raw1394_handle_status (handle) != ISO_STOP) {
>       if (raw1394_loop_iterate (handle))
>          break;
> }
> 

You can check to see if a handle is not null or see if the corresponding
fd is valid; however, your example does not make complete sense. There
is no way to know when a particular iso communication session ends
without some higher level session protocol like IEC 61883 Connection
Management Procedures. If you just need to know when your application
has completed (e.g., raw1394_stop_iso_rcv()), surely you can handle that
yourself, even from another thread!






