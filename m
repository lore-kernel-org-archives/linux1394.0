Message-ID: <40082CCA.2050709@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: 2.6.1 + latest libraw
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 16 10:48:07 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

...rocks.

I reported a week or so ago that we had had some root node issues with 
2.4.2 and some of our custom 1394 hardware. Bus resets would cause 
interesting root node problems and the bus would never start again with 
it re-insmoding the 1394 drivers.

We've been running some stress tests with latest 2.6.1 kernel looping 
hard on bus resets and it's been running for 2+ days now with nary a 
hitch. Don't know who to thank specifically, but kudos to all who've 
improved the 1394 stability, and for getting the drivers more concurrent 
with the 2.6.x releases.

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein



