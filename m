Message-ID: <3E8B125E.2010408@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: affect of plugging/unplugging running isoc apps
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 08:41:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

What exactly is the expected behavior when one pulls a cable out of/puts 
it back in to the adaptor of an app spewing/recieving data on the 
isochronous channels. So far, I've done all of my app development 
without really worrying about this. I'm always doing testing, and 
yanking cables out on the fly, isn't really an issue. But for one of our 
apps, these things will run 24x7, and I have to deal with what happens 
when someone unplugs one of the nodes and later plugs it back in.

I *believe* I have observed that with an app that is generating isoc 
data, when the cable was unpulled, though the app _acted_ like it could 
start and stop and still send data, it was not being received. And 
remained in that state, until i unloaded/reloaded the 1394 modules.

I have noticed that there is APIs in the .h file for registering a 
"reset" handler. Is this what I need to look at? What is the proper 
thing to do. Should one stop the sending fd, and restart it?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




