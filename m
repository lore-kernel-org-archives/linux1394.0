Subject: Re: IP over 1394b
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040616144004.15443.qmail@web20125.mail.yahoo.com>
References: <20040616144004.15443.qmail@web20125.mail.yahoo.com>
Message-Id: <1087400613.2637.20.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 16 08:44:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jayateerth Fouzdar <fjayateerth@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

Jai,
There is a thread with the subject "Help required on IP over 1394"
between Sreehari Babu and myself on the Linux1394 Users list that covers
this exact issue.

The summary is that eth1394 for kernels older than 2.6.4 is considered
obsolete.  Either use a newer kernel or the latest code in the
Subversion repository (linked from www.linux1394.org).  Significant
changes were merged in around the 2.6.3-2.6.4 time frame for eth1394.

Also, there is a known problem with eth1394 and 1394b chipsets.  I don't
have a 1394b card myself, so I'm waiting to hear back from Sreehari on a
test hack I sent him.  If it works for him, I'll put a cleaned up
variation in Subversion.

On Wed, 2004-06-16 at 07:40, Jayateerth Fouzdar wrote:
> Hi,
> Iam having problems with IP over 1394(eth1394). When I
> installed the cards everything seems to work properly.
> The OS has recognised the card. Even gscanbus works.
> But when I try to connect two PCs both having
> configuration given below,and try Ping, it is not
> working, even socket programs are not working. ping
> does not give any error (like destination not
> reachable) and tries indefinatley. 
> 
> SYSTEM CONFIGURATION:
> ---------------------
> Linux Kernel: 2.6.3
> IEEE1394 : IEEE1394b ohci PCI adapter card
> System: intel P4 with 40GB harddisk
> OS : Redhat Linux 9.0 kernel replaced with 2.6.3
> Drivers: Comes along with kernel (ieee1394,ohci1394   
> and eth1394)
> 
> If any one can help me to understand what is happening
> i will be very greatful.
> 
> Does eth1394 support 1394b??
> Thanks,
> Jai
> 
> 
> 		
> __________________________________
> Do you Yahoo!?
> Yahoo! Mail - You care about security. So do we.
> http://promotions.yahoo.com/new_mail
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by The 2004 JavaOne(SM) Conference
> Learn from the experts at JavaOne(SM), Sun's Worldwide Java Developer
> Conference, June 28 - July 1 at the Moscone Center in San Francisco, CA
> REGISTER AND SAVE! http://java.sun.com/javaone/sf Priority Code NWMGYKND
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg




