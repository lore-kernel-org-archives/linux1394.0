From: "Saugata Das" <saugiveera1@hotmail.com>
Subject: samba problem
Mime-Version: 1.0
Message-ID: <Sea1-F1210RnzXotJAa000258a8@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 23:25:09 2003
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

We are implementing samba based on the CIFS document. We are stuck with 
implementing the LOCK_BYTE_RANGE. If the CIFS document is to be referred, 
then we see that there is no field in this message that indicates if a 
read/write or unlock message is being sent by the client. So our question 
is, how does one determine what kind of locking the client has requested.

Thanks in advance,
Saugata Das

_________________________________________________________________
Mobile, masti, magic! Cool ringtones & logos.  http://www.msn.co.in/mobile/ 
Get noticed.




