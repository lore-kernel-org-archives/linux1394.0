Message-ID: <42933CC0.8080705@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: plug operations
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 24 07:41:56 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>

Dan,

I can't find how to use local plugs with libiec61883. There are 
functions to init and create them, but how do we know when another node 
manipulates them?

I could iterate() on the handle the plugs are created on, but how do I 
access the plug contents?

Pieter



