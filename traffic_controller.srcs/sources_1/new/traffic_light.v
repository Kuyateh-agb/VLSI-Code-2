`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Alfred G.B. Kuyateh
// Module Name: traffic_light
// Project Name: Traffic Light Controller
// Target Devices:cpg236 
module traffic_light(
 input clk, rst,
 output reg [2:0] MainHwy, SideRd
 );
 
 // Set states parameters
 parameter s0 = 3'b000,
           s1 = 3'b001,
           s2 = 3'b010,
           s3 = 3'b011,
           s4 = 3'b100,
           s5 = 3'b101;
                 
// Set output results
 parameter Red = 3'b100;
 parameter Yellow = 3'b010;
 parameter Green = 3'b001;

// Set time r for each traffic color
 parameter main_GRN_sec = 30;
 parameter All_YEL_sec =  5;
 parameter All_RED_sec =  3;
 parameter side_GRN_sec = 20;

// Set states and counters
 reg [2:0] currentState;
 reg [2:0] nextState;
 reg [31:0] counter;
 
 // always and synchronus
 always@(posedge clk or posedge rst) begin
 if(rst) begin
    currentState <= s0;
    counter <= 0;
 end
    else
         begin
         currentState <= nextState;
        if(currentState !=nextState) 
         counter <=0;
         else
        counter <= counter + 1;
      end
 end
 // always and combination
 always@(*) begin
    nextState = currentState;
    case(currentState)
    s0: if(counter==main_GRN_sec)
        nextState = s1;
       
    s1: if(counter == All_YEL_sec)
        nextState = s2;
        
    s2: if(counter== All_RED_sec)
        nextState = s3;
        
    s3: if(counter == side_GRN_sec)
        nextState = s4;
        
    s4: if(counter==All_YEL_sec)
        nextState = s5;
        
    s5: if(counter == All_RED_sec)
        nextState = s0;
        
    default: begin
            nextState = s0;
        end
    endcase
 end
 // always and countput
 always@(*)
    begin
    MainHwy = Green;
    SideRd = Red;
    
    case(currentState)
    s0: begin
        MainHwy = Green;
        SideRd =  Red;
        end
    
    s1: begin
        MainHwy = Yellow;
        SideRd =  Red;
        end
        
    s2: begin
        MainHwy = Red;
        SideRd =  Red;
        end
    
    s3: begin
        MainHwy = Red;
        SideRd =  Green;
        end
    
    s4: begin
        MainHwy = Red;
        SideRd =  Yellow;
        end
        
    s5: begin
        MainHwy = Red;
        SideRd =  Red;
        end
        
    default: 
        begin
        MainHwy = Red;
        SideRd = Red;
        end
    endcase
    end
endmodule
