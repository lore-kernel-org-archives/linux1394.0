Subject: more ieee1394 strangeness
From: Ben Konrath <ben@bagu.org>
Message-Id: <1087441907.21204.33.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 16 20:12:12 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,

Last night I compiled 2.6.7-rc3 as Ben Colins suggested and ran a script
that causes heavy IO on my firewire harddrive. It worked flawlessly. I
processed about 160 Gb of data in about 8 hours without a glitch. 

So tonight I tried a similar script on a different firewire harddrive
(the same one that caused an oops with 2.6.6) and I got another oops.

Here's what I did:

 * I noticed that the firewire bus died, so i unmounted the stale entry
   listed in 'df'.
 * I unplugged the cable attached to the computer a re-inserted it, but 
   drive didn't show up.
 * Next I power downed the drive then powered it up again. 
 * at this point I got the oops. I know this because I was doing 
   'tail -f /var/log/syslog'.

The syslog is at www.bagu.org/syslog.txt as it was a little too long to
post here.

The way I see it, there are two possibilities of a cause of my problems:
(1) the type of I/O that I'm doing is finding bugs in the ieee1394 stack
OR
(2) the chipset in one of the harddrives is buggy. 

I'm going to switch harddrive cases and check if I get the same
problems. I'll report back what I find. If you want any other info,
please ask.

Thanks, Ben


   




