Message-ID: <3FE09C56.8040106@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: loop_iterate returns a -1
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 17 10:12:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>
Cc: "Hill, Russel" <RHill@key.net>

why does this happen? I've googled and looked raw1394.h, but it doesn't 
give a lot of detail. I've got a library that an application uses to 
grab a picture over 1394. It fails loop_iterate with a -1. I'm not doing 
a select/poll at all. perror doesn't show anything though. If I build a 
little standalone app it works fine. In the library mode, the calling 
application sets up a separate pthread to call from. I'm running about a 
six month old version of the driver on 2.4.20. I know, update, I'm 
hoping 2.6 will hurry up, and then I'll just make the big jump there.

-- 
Travis Griggs
Objoligist
Key Technology
Conformity is not an excuse for Cranial Convalescence




