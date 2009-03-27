From: alaney doria <homestagestudio@netcabo.pt>
Subject: libraw & libiec61883
Date: Fri, 27 Mar 2009 17:21:27 +0000 (UTC)
Message-ID: <loom.20090327T170108-674@post.gmane.org>
Mime-Version: 1.0
Sender: news <news@ger.gmane.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi 

I would like to ask if libiec61883 implements  the specification iec61883-6?

Another question is related with libraw. (my current version 2.1)

I have a firewire device that i'm trying to read its configuration rom but when
i try instead of reading the device configuration is reading the computer stack.
 I'm using fedora 10, so when i create the handle for the device it report well
that  the device is /fw1, when i use  grep i have:

 grep . /sys/bus/firewire/devices/fw1/*
Binary file /sys/bus/firewire/devices/fw1/config_rom matches
/sys/bus/firewire/devices/fw1/dev:248:1
/sys/bus/firewire/devices/fw1/guid:0x00a0de00000103e8
/sys/bus/firewire/devices/fw1/model:0x100010
/sys/bus/firewire/devices/fw1/model_name:n series FW
/sys/bus/firewire/devices/fw1/uevent:MAJOR=248
/sys/bus/firewire/devices/fw1/uevent:MINOR=1
/sys/bus/firewire/devices/fw1/vendor:0x00a0de
/sys/bus/firewire/devices/fw1/vendor_name:Yamaha

but when I try to read the configuration rom it reads from the fw0 and not from
fw1, here is part the code:

raw1394_dev_handle = raw1394_new_handle_on_port(0);
  
  size_t rom_size;
  quadlet_t buffer[256];
  unsigned char version;
  ///Tentar enviar um comando 
   int i=0;
   for( i=0;i<256;i++)
      buffer[i]=0;

   int res;
   res = raw1394_get_config_rom(raw1394_dev_handle,buffer,256,&rom_size, &version);
   if(res == 0 )
    {

       struct gm_rom_conf  rom_conf;
       
       mlan_get_config_rom(&rom_conf,buffer); //parse the configuration room
       
       printf(".:INFO: Rom version: %s\n", version);
       printf(".:INFO: Rom Size: %d\n", rom_size);
         //small test
         printf(".:INFO: ROM Info length:%u\n", rom_conf.rom_header.info_length);
         printf(".:INFO: ROM CRC length:%u\n", rom_conf.rom_header.crc_length);
         printf(".:INFO: ROM CRC value:%u\n", rom_conf.rom_header.rom_crc_value);
         printf("\t\t+Bus Info Block\n");
         printf("\t\t.:-irmc:%u\n", rom_conf.bus_info_block.irmc);
         printf("\t\t.:-cms:%u\n", rom_conf.bus_info_block.cmc);
         printf("\t\t.:-isc:%u\n", rom_conf.bus_info_block.isc);
         printf("\t\t.:-bmc:%u\n", rom_conf.bus_info_block.bmc);
         printf("\t\t.:-cyc_clk_acc:%u\n", rom_conf.bus_info_block.cyc_clk_acc);
         printf("\t\t.:-max_rec:%u\n", rom_conf.bus_info_block.max_rec);
                
    }
   else
    {
      printf(".: ERR: Nao foi possivel retirar configuracao da rom!!",res);
      
    }
  return EXIT_SUCCESS;
}

so I would like to know maybe i'm doing something wrong. 





