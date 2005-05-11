Message-Id: <200505111008.j4BA8jp00175@netlx014.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: bus reset after adding host
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 11 03:14:45 2005
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, all,
in Firewire code for Linux 2.4, I see whenever a new host is added, there
will be a long bus reset triggered from "hpsb_add_host", but in code for
Linux 2.6, the bus reset is missing from "hpsb_add_host". What is the reason
that we can skip the long bus reset after adding a new host? 

Zhang Yuchen, MSc. Student
Control Lab.
Faculty of Electrical Engineering
University of Twente 
The Netherlands




