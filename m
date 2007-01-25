Message-ID: <45B848CC.80808@ampex.com>
Date: Wed, 24 Jan 2007 22:06:04 -0800
From: Li Juen Hwang <lwen@ampex.com>
MIME-Version: 1.0
Subject: Window XP crashes when connecting with my Linux 1394 device with
	sbp2 process running
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>	<59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com>
	<tkrat.505706730e0fd004@s5r6.in-berlin.de>
In-Reply-To: <tkrat.505706730e0fd004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, lwen@ampex.com


Hi,

    i wonder if anyone have the similar experience and seek for
    advices of how to avoid the crash. Here is the detailed info.

    Our product is a huge storage device controlled by monta-vista
    Linux running on power-pc.
    The 1394 chip on the system is Texas Instrument TSB12LV32 and
    is used for transferring data to a process (an initiator) running
    on Window (XP).
    I developed a driver for the 1394 chip on Linux.
    We also compiled an application on Linux which (as a target) sends
    SCSI response to Window on SBP2 and1394 stacks. But note that
    our SBP2 is user space library, not the one in Linux kernel.

    The procedures to start the system is
    1. Boot Linux kernel and started the target application.
        Also start Window XP.
    2. Connect the 1394 cable between our system and Window.

    We hope that Window can automatically recognize our system
    as an SBP2 device.

    However, sometimes it works but not always. Window sometimes
    crashes with the following message read from Event Viewer.

    .....   Source: System Error
    .....   Event ID: 1003
    Error code 1000007e, parameter1 c0000005, parameter2 ed67338f,
    parameter3 f24aac70, parameter4 f24aa96c

    ....    Source: Service Control Manager
    ....    Event ID: 7000
    The NDIS Usermode I/O Protocol service failed to start due to the
    following error:
    The system cannot find the file specified.

    .....   Source: Service Control Manager
    .....   Event ID: 7001
    The Wireless Zero Configuration service depends on the NDIS Usermode
    I/O Protocol service which failed to start because of the following 
error:
    The system cannot fine the file specified.

    ....    Source: Service Control Manger
    ....    Event ID: 7023
    The Nework Connnections service terminated with the following error:
    The specified module count not be found.

    ....    Source: Service Control Manager
    ....    Event ID: 7001
    The Windows Firewall/Internet Connection Sharing (ICS) service depends
    on the Network Connections service which failed to start because of the
    following error:
    The specified module could not be found.

    .....   Source: Service Control Manager
    .....   Event ID: 7023
    The Security Center service terminated with the following error:
    The specified module could not be found.

    We've used a 1394 bus analyzer to watch all 1394 packets but could
    not find any illegal packets on the wire.Window SBP2 driver seems
    exchanged SCSI commands with us without much problem, but
    then Window suddenly die.
    Can anybody help?
    Thanks much.


    Li-Juen





   



