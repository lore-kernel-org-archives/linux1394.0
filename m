Message-ID: <20040312163506.26298.qmail@web40413.mail.yahoo.com>
From: Todd <to_dd@yahoo.com>
Subject: issue sending DV using dvconnect 
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 12 08:55:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm having a problem with the dvconnect application. 
The capture function works perfectly.  I'm having the
issue when I attempt to send DV to a Pinnacle Systems
MovieBoxDV.  

1. Power up the Pinnacle Movie DV, the video output is
a "black screen".
2. run the following:
   # ./dvconnect -s kag.dv
   the video screen briefly flashes grey blocks, then
switches to colorbars.
3. run the command from the README.dvconnect
   # ./dvconnect -s --syt-offset=11000 <kag.dv	
   a segmentation fault occurs

It looks like the "poptGetNextOpt" function call from
the following section of code causes the segmentation
fault.
===== snip =====
        optCon = poptGetContext(NULL, argc, 
                                (const char **)argv,
option_table, 0);
        poptSetOtherOptionHelp(optCon, "<raw dv file
or - for stdin/stdout>");

        while ((rc = poptGetNextOpt(optCon)) > 0) {
                switch (rc) {
                case 'v':

                        fprintf(stderr,"dvconnect:
version %s, "
                               
"http://libdv.sourceforge.net/\n",
                                "CVS 05/06/2001");
                        return 0;
                        break;
                default:
                        break;
                }
        }
===== snip =====

Here are some details on my configuration:
  RedHat 8, 2.4.18
  libdv-0.99
  popt-1.7-1.06

I saw the following message in the readme file
"#warning dvconnect can not work without libpopt!"
Since poptGetNextOpt is from that library I wonder if
I have a version issue.  Any advice would be greatly
appreciated.

best regards,
Todd

__________________________________
Do you Yahoo!?
Yahoo! Search - Find what you’re looking for faster
http://search.yahoo.com



