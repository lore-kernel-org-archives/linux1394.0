Message-ID: <3E14D0CF.8010304@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: diff between recv and send handl
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 15:56:53 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Looking at the typedefs for iso send and recieve handlers, one uses an 
int for the cycle, the other an unsigned int. Shouldn't these be 
similiar? Just what does that whole cycle (matching) thing do anyway?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




