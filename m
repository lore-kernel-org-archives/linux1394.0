From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Bus reset problem in IP/1394.Linux able to ping  XP
Message-ID: <20030425154459.A13841@morpheus>
References: <20030425100855.17072.qmail@webmail25.rediffmail.com> <1051289942.7574.2903.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1051289942.7574.2903.camel@stevek>; from kinnebergsteve@acmsystems.com on Fri, Apr 25, 2003 at 09:59:02AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 12:47:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>, rajamd@india.hp.com, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> moment.  It will include a change to how the ISO context is allocate. 
> It still wont be technically right but it may fix your problem.

Hi guys - just as a reminder, you can't init or shutdown an ISO
context from an interrupt or tasklet. It must be from process context
or a kernel thread. You can, however, use iso_*_stop() and
iso_*_start() from an interrupt.

Dan



