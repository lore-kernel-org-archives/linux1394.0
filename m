Subject: Re: Bus reset problem in IP/1394.Linux able to ping  XP
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030425154459.A13841@morpheus>
References: <20030425100855.17072.qmail@webmail25.rediffmail.com>
	<1051289942.7574.2903.camel@stevek>  <20030425154459.A13841@morpheus>
Message-Id: <1051301688.7574.2963.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 13:15:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>, rajamd@india.hp.com, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-04-25 at 12:44, Dan Maas wrote:
> * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> > moment.  It will include a change to how the ISO context is allocate. 
> > It still wont be technically right but it may fix your problem.
> 
> Hi guys - just as a reminder, you can't init or shutdown an ISO
> context from an interrupt or tasklet. It must be from process context
> or a kernel thread. You can, however, use iso_*_stop() and
> iso_*_start() from an interrupt.

Thanks for the reminder.  The change, that'll be included in the link
fragmentation patch, will move it to a process context.

> 
> Dan
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




