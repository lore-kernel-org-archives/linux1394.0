Subject: jack driver and the event loop
From: Bob Ham <rah@bash.sh>
Message-Id: <1046920849.10151.36.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 19:21:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

The solution to the problem of having jack wait on an event and then
later deal with it is to split raw1394_loop_iterate into two parts.  The
first reads the current event and the second deals with it.  You can
then make a function to find out the type of the event that the jack
driver can use in between the first and second functions.  I suggest
raw1394_loop_begin, raw1394_loop_complete and raw1394_loop_req_type. 
You can then just make raw1394_loop_iterate use these functions.  I'll
have a bash at this tomorrow.

I'm working on getting jack to do raw iso for the moment, like you
suggested, but I assume it wouldn't be a problem to put the above mode
of operation into libiec61883 as well.

Bob

-- 
Bob Ham <rah@bash.sh>




