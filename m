Message-ID: <20040727172913.99888.qmail@web20926.mail.yahoo.com>
From: Silviu Druma <silviudr@yahoo.com>
Subject: 1394 Format_7 read delay
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 27 10:30:30 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I'm experiencing about 20 ms. delay when changing the
region of interest for a 1394 camera. Running the
debugger I've noticed that the software waits in a
read operation. Anyone has any idea how I can reduce
this delay? I have to be able to switch from 1280 x 20
to 1280 x 1024 in about 3 ms at runtime.

Thank you.

Silviu


		
__________________________________
Do you Yahoo!?
Yahoo! Mail Address AutoComplete - You start. We finish.
http://promotions.yahoo.com/new_mail 



