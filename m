Subject: modules.ieee1394map
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Message-Id: <1088522485.628.59.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 29 08:23:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394 development list <libdc1394-devel@lists.sourceforge.net>

Hi all,

I tried to make hotplug work with IIDC cameras but it does not work.
This seems to be because the hotplug file "modules.ieee1394map" contains
only the 0x100 version number, while IIDC cameras can have 0x100, 0x101
or 0x102.

Wouldn't it be good to add these lines to the hotplug file?

Damien

-- 
  _    Damien Douxchamps
 ('-   PhD Student / Research Assistant
 //\   Image Processing Group, Communications Lab, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




